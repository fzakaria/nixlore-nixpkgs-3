From: "Michael Fellinger" <michael.fellinger@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-cli: init at 0.31.0
Date: Sat, 30 Nov 2019 01:47:03 +0000
Message-ID: <74718.patch.627e8d93273a@nixpkgs.nixlore.dev>
In-Reply-To: <74718@nixpkgs.nixlore.dev>
References: <74718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74718/commits/627e8d93273a5bc730dc8f456706be89d6aae594
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/crystal/default.nix |   5 +-
 .../compilers/crystal/update-package.cr       | 136 ++++++++++++++++++
 .../compilers/crystal/update-package.nix      |  21 +++
 pkgs/development/web/amber/default.nix        |  30 ++++
 pkgs/development/web/amber/shards.nix         | 128 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 6 files changed, 320 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/development/compilers/crystal/update-package.cr
 create mode 100644 pkgs/development/compilers/crystal/update-package.nix
 create mode 100644 pkgs/development/web/amber/default.nix
 create mode 100644 pkgs/development/web/amber/shards.nix

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 4032f0b5e927..43133c185ea4 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -136,8 +136,9 @@ let
       export PATH=${lib.makeBinPath checkInputs}:$PATH
     '';
 
-    passthru.buildCrystalPackage = callPackage ./build-package.nix {
-      crystal = compiler;
+    passthru = let args = { crystal = compiler; }; in {
+      buildCrystalPackage = callPackage ./build-package.nix args;
+      updateCrystalPackage = callPackage ./update-package.nix args;
     };
 
     meta = with lib; {
diff --git a/pkgs/development/compilers/crystal/update-package.cr b/pkgs/development/compilers/crystal/update-package.cr
new file mode 100755
index 000000000000..e48b2e564a9a
--- /dev/null
+++ b/pkgs/development/compilers/crystal/update-package.cr
@@ -0,0 +1,136 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -p cacert crystal crystal2nix shards nix-prefetch-github -i crystal
+
+require "json"
+require "http/client"
+require "file_utils"
+
+class Updater
+  class Release
+    JSON.mapping({
+      tag_name: String,
+      prerelease: Bool,
+      published_at: Time,
+    })
+  end
+
+  class Prefetch
+    JSON.mapping({ sha256: String })
+  end
+
+  API_URL = "https://api.github.com"
+  RAW_URL = "https://raw.githubusercontent.com"
+  HEADERS = HTTP::Headers{ "Accept" => "application/vnd.github.v3+json" }
+
+  getter owner : String, repo : String
+
+  def initialize(@owner, @repo); end
+
+  # use APIv3 because v4 requires a token
+  def releases
+    url = API_URL + "/repos/#{owner}/#{repo}/releases"
+
+    HTTP::Client.get(url, HEADERS) do |response|
+      Array(Release).from_json(response.body_io)
+    end
+  end
+
+  def last_release
+    releases.reject(&.prerelease).max_by do |release|
+      release.published_at
+    end
+  end
+
+  def update!
+    release = last_release
+    unless release
+      STDERR.puts "Couldn't find latest release"
+      exit 1
+    end
+
+    clean
+    update_lock(release.tag_name)
+    crystal2nix
+    update_nix(release.tag_name)
+    clean
+
+  rescue ex
+    STDERR.puts ex.inspect
+    exit 1
+  end
+
+  def update_lock(tag)
+    url = RAW_URL + "/#{owner}/#{repo}/#{tag}/shard.lock"
+    puts url
+
+    HTTP::Client.get(url) do |response|
+      case response.status
+      when HTTP::Status::OK
+        File.open("shard.lock", "w") do |fd|
+          IO.copy(response.body_io, fd)
+        end
+      when HTTP::Status::NOT_FOUND
+        update_lock_from_yml(tag)
+      else
+        raise "Unknown response: #{response.status_code}"
+      end
+    end
+  end
+
+  def update_lock_from_yml(tag)
+    url = RAW_URL + "/#{owner}/#{repo}/#{tag}/shard.yml"
+    puts url
+
+    HTTP::Client.get(url) do |response|
+      File.open("shard.yml", "w") do |fd|
+        IO.copy(response.body_io, fd)
+      end
+    end
+
+    system("shards", ["lock"])
+  end
+
+  def crystal2nix
+    system("crystal2nix")
+  end
+
+  def update_nix(tag)
+    md = tag.match(/v(.*)/)
+    return unless md
+
+    version = md[1]
+    hash = prefetch(tag).sha256
+
+    updated = File.read("default.nix")
+      .gsub(/version = "[^"]+";/){ %(version = "#{version}";) }
+      .gsub(/sha256 = "[^"]+";/){ %(sha256 = "#{hash}";) }
+
+    File.write("default.nix", updated)
+  end
+
+  def prefetch(tag)
+    args = ["--prefetch", "--rev", tag, owner, repo]
+    Process.run("nix-prefetch-github", args) do |process|
+      process.error.each_line do |line|
+        STDERR.puts line
+      end
+      Prefetch.from_json(process.output)
+    end
+  end
+
+  def clean
+    %w[ shard.lock shard.yml ].each do |path|
+      FileUtils.rm_rf path
+    end
+  end
+end
+
+owner = ARGV[0]?
+repo = ARGV[1]?
+
+unless owner && repo
+  STDERR.puts "usage: update-crystal-package owner repo"
+  exit 1
+end
+
+Updater.new(owner, repo).update!
diff --git a/pkgs/development/compilers/crystal/update-package.nix b/pkgs/development/compilers/crystal/update-package.nix
new file mode 100644
index 000000000000..5ac1b0380316
--- /dev/null
+++ b/pkgs/development/compilers/crystal/update-package.nix
@@ -0,0 +1,21 @@
+{ lib, crystal, writeShellScript, makeWrapper, crystal2nix, nix-prefetch-github, shards, git }:
+let
+  update = crystal.buildCrystalPackage {
+    name = "update-crystal-package";
+    version = "0.0.1";
+    unpackPhase = ''
+      cp ${./update-package.cr} update-package.cr
+    '';
+    buildInputs = [ makeWrapper ];
+    crystalBinaries.update-crystal-package.src = "update-package.cr";
+
+    postInstall = ''
+      wrapProgram $out/bin/update-crystal-package --prefix PATH : ${lib.makeBinPath [
+        nix-prefetch-github crystal2nix shards git
+      ]}
+    '';
+  };
+in { owner, repo }:
+writeShellScript "update-crystal-package.sh" ''
+  ${update}/bin/update-crystal-package ${owner} ${repo}
+''
diff --git a/pkgs/development/web/amber/default.nix b/pkgs/development/web/amber/default.nix
new file mode 100644
index 000000000000..890e27be1556
--- /dev/null
+++ b/pkgs/development/web/amber/default.nix
@@ -0,0 +1,30 @@
+{ lib, crystal, fetchFromGitHub, sqlite, pkgconfig }:
+
+crystal.buildCrystalPackage rec {
+  name = "amber";
+  version = "0.31.0";
+  owner = "amberframework";
+  repo = "amber";
+
+  src = fetchFromGitHub {
+    inherit owner repo;
+    rev = "v${version}";
+    sha256 = "0pygy42gx64qmg4m6lj1cfwmm8g7fka08rx3qvp03z6zjj2qs77k";
+  };
+
+  buildInputs = [ sqlite pkgconfig ];
+
+	shardsFile = ./shards.nix;
+
+  crystalBinaries.amber.src = "src/amber/cli.cr";
+
+  passthru.updateScript = crystal.updateCrystalPackage { inherit owner repo; };
+
+  meta = {
+    description = "Crystal web framework that makes building applications fast, simple, and enjoyable";
+    homepage = https://amberframework.org/;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ manveru ];
+    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/development/web/amber/shards.nix b/pkgs/development/web/amber/shards.nix
new file mode 100644
index 000000000000..a99b32ab2f2b
--- /dev/null
+++ b/pkgs/development/web/amber/shards.nix
@@ -0,0 +1,128 @@
+{
+  amber_router = {
+    owner = "amberframework";
+    repo = "amber-router";
+    rev = "v0.3.0";
+    sha256 = "0w89qlqnpdnbg1zbycwpwfcfvnwzp6ccxl4jb77y66hzkfizgz7h";
+  };
+  ameba = {
+    owner = "veelenga";
+    repo = "ameba";
+    rev = "v0.10.1";
+    sha256 = "0dcw7px7g0c5pxpdlirhirqzhcc7gdwdfiwb9kgm4x1k74ghjgxq";
+  };
+  callback = {
+    owner = "drujensen";
+    repo = "callback";
+    rev = "v0.7.1";
+    sha256 = "0a3719nx5dwlv04kv86h8cwxi8kqcjdypyswgsamr7asajwvs41m";
+  };
+  cli = {
+    owner = "drujensen";
+    repo = "cli";
+    rev = "v0.8.0";
+    sha256 = "0qvlf5hgzxrabfqv1kh4jz5398xg8bn4i0gz4qz4hjr4rqfrbd66";
+  };
+  compiled_license = {
+    owner = "elorest";
+    repo = "compiled_license";
+    rev = "v0.1.3";
+    sha256 = "1m7blpj1y4rxgga1cik6xh3pdcagqfba6bq98wv5f9lnjd4jpiky";
+  };
+  db = {
+    owner = "crystal-lang";
+    repo = "crystal-db";
+    rev = "v0.7.0";
+    sha256 = "0is08qrz5wc09j052jsj67zwmg362xv4k2wl353hn7lzim3s517j";
+  };
+  exception_page = {
+    owner = "crystal-loot";
+    repo = "exception_page";
+    rev = "v0.1.2";
+    sha256 = "0j5ishhyriq9p339yaawrmawl9wgmp1paniq30a8d6a0568h3avq";
+  };
+  inflector = {
+    owner = "phoffer";
+    repo = "inflector.cr";
+    rev = "v0.1.8";
+    sha256 = "1qbm2glis62r6zprm7gb94y9xyj5iv5bbabmylka99l2iq9p80ms";
+  };
+  kilt = {
+    owner = "jeromegn";
+    repo = "kilt";
+    rev = "v0.4.0";
+    sha256 = "1w9ib6j4xhwxdxx58nzc06gw7ci7vga03vgj1z1bnklamb0b0l0k";
+  };
+  liquid = {
+    owner = "TechMagister";
+    repo = "liquid.cr";
+    rev = "v0.3.2";
+    sha256 = "12z3nkqyqfi792p3hak1adr1i5qmphhywdj60ykqlyrrpfwrmpcx";
+  };
+  micrate = {
+    owner = "amberframework";
+    repo = "micrate";
+    rev = "v0.4.1";
+    sha256 = "1msby94rgyydcf2c6vjkvzz2n5a1z754nwizr5y9rpmhdgvcyhai";
+  };
+  mysql = {
+    owner = "crystal-lang";
+    repo = "crystal-mysql";
+    rev = "v0.9.0";
+    sha256 = "05pd5llk1swjxv8bzrrr3dqfg1d2ay43263wp7lp19lj0q9l267x";
+  };
+  optarg = {
+    owner = "drujensen";
+    repo = "optarg";
+    rev = "v0.7.0";
+    sha256 = "1712xjsygbak9wss7fbd5n2qjq9y037bg4md5grid18w6hriwg9d";
+  };
+  pg = {
+    owner = "will";
+    repo = "crystal-pg";
+    rev = "v0.19.0";
+    sha256 = "19w7saa30761jxflr7r3h93al7iidlp7mw39myd0kv65bwc4gv0v";
+  };
+  pool = {
+    owner = "ysbaddaden";
+    repo = "pool";
+    rev = "v0.2.3";
+    sha256 = "00wxadhl6v82yyjl28kzmr9kv1yq6msv9dqhbsqdrdq0gg2hnvrs";
+  };
+  redis = {
+    owner = "stefanwille";
+    repo = "crystal-redis";
+    rev = "v2.2.1";
+    sha256 = "1x69mnm5c9ng1l4bxh5ckn08jw2p0dv5pfxpfa9s6v63hhxv07lx";
+  };
+  shell-table = {
+    owner = "luckyframework";
+    repo = "shell-table.cr";
+    rev = "078a04ea58ead5203bb435a3b5fff448ddabaeea";
+    sha256 = "0lpza6q7bp3h939babs74dlhvkjnbz5kl2ax8vhais94y0q17yda";
+  };
+  slang = {
+    owner = "jeromegn";
+    repo = "slang";
+    rev = "v1.7.1";
+    sha256 = "06vkvf6ipknzcjcfirfc1qd2x4nngmksry3mz63751saabi6bq84";
+  };
+  sqlite3 = {
+    owner = "crystal-lang";
+    repo = "crystal-sqlite3";
+    rev = "v0.14.0";
+    sha256 = "0hmfya6zj2nhyqk910hj250p5dhiw52s7pm3ykk9vlbfs4wj74mi";
+  };
+  string_inflection = {
+    owner = "mosop";
+    repo = "string_inflection";
+    rev = "v0.2.1";
+    sha256 = "10vkr28h7n53ijjv57ldxhh473086qg313lzs55a7wsh0zgc104m";
+  };
+  teeplate = {
+    owner = "mosop";
+    repo = "teeplate";
+    rev = "v0.8.0";
+    sha256 = "0i3901y0pfi704zw34hyhn3mhfy5z9zfn1q500ar6gilglqsr0mf";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a4596363ae2..9f5bbd3196a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2950,6 +2950,8 @@ in
 
   ### DEVELOPMENT / EMSCRIPTEN
 
+  amber-cli = callPackage ../development/web/amber { };
+
   buildEmscriptenPackage = callPackage ../development/em-modules/generic { };
 
   carp = callPackage ../development/compilers/carp { };
