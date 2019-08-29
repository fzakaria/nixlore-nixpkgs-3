From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] invidious: init at 0.19.1
Date: Thu, 29 Aug 2019 00:44:23 +0000
Message-ID: <67664.patch.7565feda3dac@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664/commits/7565feda3dac4fd92901ab48b56af7c328f02aab
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/invidious/default.nix | 59 ++++++++++++++++++++++++++++++
 pkgs/servers/invidious/shards.nix  | 44 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/servers/invidious/default.nix
 create mode 100644 pkgs/servers/invidious/shards.nix

diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
new file mode 100644
index 000000000000..301add5bfc07
--- /dev/null
+++ b/pkgs/servers/invidious/default.nix
@@ -0,0 +1,59 @@
+{ lib, crystal, fetchgit, git, libxml2, sqlite, openssl_1_0_2, yaml2json }:
+crystal.buildCrystalPackage rec {
+  pname = "invidious";
+  version = "0.19.1";
+
+  src = fetchgit {
+    url = "https://github.com/omarroth/invidious.git";
+    rev = version;
+    sha256 = "1z3s9qq6bzzgwjyijffy46cby2f8n03461a0ykpwsjhlyd9ls8bf";
+    # Needed for extracting commit history, as well as for git version embedding
+    deepClone = true;
+  };
+
+  nativeBuildInputs = [ git ];
+
+  postPatch = ''
+    # Patch the assets and locales paths to be absolute
+    sed -i src/invidious.cr \
+      -e 's|public_folder "assets"|public_folder "${placeholder "out"}/share/invidious/assets"|g'
+    sed -i src/invidious/helpers/i18n.cr \
+      -e 's|File.read("locales/|File.read("${placeholder "out"}/share/invidious/locales/|g'
+
+    # Make sql script paths absolute
+    sed -i config/migrate-scripts/* src/invidious/helpers/helpers.cr \
+      -e 's|config/sql|${placeholder "out"}/share/invidious/config/sql|g'
+
+    # https://github.com/omarroth/invidious/pull/729
+    sed -i config/migrate-scripts/migrate-db-3646395.sh \
+      -e 's|psql invidious <|psql invidious kemal <|g'
+  '';
+
+  shardsFile = ./shards.nix;
+  crystalBinaries.invidious.src = "src/invidious.cr";
+
+  buildInputs = [ libxml2 sqlite openssl_1_0_2 ];
+
+  postInstall = ''
+    mkdir -p $out/nix-support/invidious $out/share/invidious/config
+
+    # Extract the list of past commits in chronological order, such that when
+    # migrating, we know which migration scripts need to be run, since migration
+    # scripts are named after the commit they introduced the change
+    # necessitating it
+    git rev-list --abbrev-commit --reverse HEAD > $out/nix-support/invidious/pastcommits
+
+    # Copy static parts
+    cp -r assets locales $out/share/invidious
+    cp -r config/{sql,migrate-scripts} $out/share/invidious/config
+
+    chmod +x $out/share/invidious/config/migrate-scripts/*
+  '';
+
+  meta = with lib; {
+    description = "Invidious is an alternative front-end to YouTube";
+    homepage = "https://invidio.us/";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ infinisil ];
+  };
+}
diff --git a/pkgs/servers/invidious/shards.nix b/pkgs/servers/invidious/shards.nix
new file mode 100644
index 000000000000..bef4b3221a22
--- /dev/null
+++ b/pkgs/servers/invidious/shards.nix
@@ -0,0 +1,44 @@
+{
+  db = {
+    owner = "crystal-lang";
+    repo = "crystal-db";
+    rev = "dcd0af5ce81b5a43305e02846106633373f65004";
+    sha256 = "1gf6ylzcb8ywpy6m7w7d49xnvn6q636xb86f3vh292s1kml3vm99";
+  };
+  exception_page = {
+    owner = "crystal-loot";
+    repo = "exception_page";
+    rev = "v0.1.2";
+    sha256 = "0j5ishhyriq9p339yaawrmawl9wgmp1paniq30a8d6a0568h3avq";
+  };
+  kemal = {
+    owner = "kemalcr";
+    repo = "kemal";
+    rev = "v0.26.0";
+    sha256 = "0ja5q87djz43fdwc6wgvghgd0qly9pliwjcw4gidb8vwvjmn8hsx";
+  };
+  kilt = {
+    owner = "jeromegn";
+    repo = "kilt";
+    rev = "v0.4.0";
+    sha256 = "1w9ib6j4xhwxdxx58nzc06gw7ci7vga03vgj1z1bnklamb0b0l0k";
+  };
+  pg = {
+    owner = "will";
+    repo = "crystal-pg";
+    rev = "v0.18.1";
+    sha256 = "0q2ckgwmyh03cd13lw0p2h7cyqdrggml39f3hw0hx2h4a7wjl9mg";
+  };
+  radix = {
+    owner = "luislavena";
+    repo = "radix";
+    rev = "v0.3.9";
+    sha256 = "19pksfr7ddc31hvikb433jg0zav1ar93k6zmsgaf3vsrjnvia3ix";
+  };
+  sqlite3 = {
+    owner = "crystal-lang";
+    repo = "crystal-sqlite3";
+    rev = "v0.13.0";
+    sha256 = "0myd9vvz40wnwl5ij1n1sva63nnmdbfv6xka5fb4y7v77l512y7c";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09bd48b084ba..5547bee46910 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4118,6 +4118,8 @@ in
 
   intel-media-sdk = callPackage ../development/libraries/intel-media-sdk { };
 
+  invidious = callPackage ../servers/invidious { };
+
   invoice2data  = callPackage ../tools/text/invoice2data  { };
 
   inxi = callPackage ../tools/system/inxi { };
