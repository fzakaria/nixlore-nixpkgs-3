From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] invidious: 0.19.1 -> 0.20.1
Date: Thu, 29 Aug 2019 00:44:29 +0000
Message-ID: <67664.patch.5a62aac6ebf3@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664/commits/5a62aac6ebf3d7cf4711eaa378d6de4dab240519
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/invidious/default.nix | 39 +++---------------------------
 pkgs/servers/invidious/shards.nix  | 34 ++++++++++++++++++++------
 2 files changed, 30 insertions(+), 43 deletions(-)

diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index 5efaf3818852..03f5f6340353 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -1,44 +1,18 @@
-{ lib, crystal, fetchgit, git, libxml2, sqlite, openssl_1_0_2, imagemagick7, writeText }:
+{ lib, crystal, fetchgit, git, libxml2, sqlite, openssl_1_0_2, librsvg, writeText }:
 crystal.buildCrystalPackage rec {
   pname = "invidious";
-  version = "0.19.1";
+  version = "0.20.1";
 
   src = fetchgit {
     url = "https://github.com/omarroth/invidious.git";
     rev = version;
-    sha256 = "1y062ngy0wi6aa4bnz68c6jniy6c6bmz6lcvh40gz7c85rwqm23g";
+    sha256 = "17il5mmmz5960aask63wv8vyy3hkyrq30ak5vzdql9pwcmdf6zs8";
     # Needed for extracting commit history, as well as for git version embedding
     deepClone = true;
   };
 
   nativeBuildInputs = [ git ];
 
-  patches = [ (writeText "patch" ''
-    diff --git a/src/invidious.cr b/src/invidious.cr
-    index 315363d..d0cda68 100644
-    --- a/src/invidious.cr
-    +++ b/src/invidious.cr
-    @@ -5202,4 +5202,5 @@ add_context_storage_type(Preferences)
-     add_context_storage_type(User)
-
-     Kemal.config.logger = logger
-    +Kemal.config.port = config.external_port || 3000
-     Kemal.run
-    diff --git a/src/invidious/helpers/utils.cr b/src/invidious/helpers/utils.cr
-    index 69aae83..91e1c14 100644
-    --- a/src/invidious/helpers/utils.cr
-    +++ b/src/invidious/helpers/utils.cr
-    @@ -209,7 +209,7 @@ end
-
-     def make_host_url(config, kemal_config)
-       ssl = config.https_only || kemal_config.ssl
-    -  port = config.external_port || kemal_config.port
-    +  port = kemal_config.port
-
-       if ssl
-         scheme = "https://"
-  '') ];
-
   postPatch = ''
     # Patch the assets and locales paths to be absolute
     sed -i src/invidious.cr \
@@ -50,13 +24,8 @@ crystal.buildCrystalPackage rec {
     sed -i config/migrate-scripts/* src/invidious/helpers/helpers.cr \
       -e 's|config/sql|${placeholder "out"}/share/invidious/config/sql|g'
 
-    # https://github.com/omarroth/invidious/pull/729
-    sed -i config/migrate-scripts/migrate-db-3646395.sh \
-      -e 's|psql invidious <|psql invidious kemal <|g'
-
-    # Needed for captcha to work. Note that imagemagick7_light wouldn't work
     substituteInPlace src/invidious/users.cr \
-      --replace 'Process.run(%(convert' 'Process.run(%(${imagemagick7}/bin/convert'
+      --replace 'Process.run(%(rsvg-convert' 'Process.run(%(${lib.getBin librsvg}/bin/rsvg-convert'
   '';
 
   shardsFile = ./shards.nix;
diff --git a/pkgs/servers/invidious/shards.nix b/pkgs/servers/invidious/shards.nix
index bef4b3221a22..d37c047c4cb4 100644
--- a/pkgs/servers/invidious/shards.nix
+++ b/pkgs/servers/invidious/shards.nix
@@ -2,8 +2,8 @@
   db = {
     owner = "crystal-lang";
     repo = "crystal-db";
-    rev = "dcd0af5ce81b5a43305e02846106633373f65004";
-    sha256 = "1gf6ylzcb8ywpy6m7w7d49xnvn6q636xb86f3vh292s1kml3vm99";
+    rev = "v0.7.0";
+    sha256 = "0is08qrz5wc09j052jsj67zwmg362xv4k2wl353hn7lzim3s517j";
   };
   exception_page = {
     owner = "crystal-loot";
@@ -14,8 +14,8 @@
   kemal = {
     owner = "kemalcr";
     repo = "kemal";
-    rev = "v0.26.0";
-    sha256 = "0ja5q87djz43fdwc6wgvghgd0qly9pliwjcw4gidb8vwvjmn8hsx";
+    rev = "v0.26.1";
+    sha256 = "169pwkjmk7x6j8i0rf5rpyk1y0hl7jaf9h6yrq4ha2ag9yq9i8fr";
   };
   kilt = {
     owner = "jeromegn";
@@ -23,11 +23,29 @@
     rev = "v0.4.0";
     sha256 = "1w9ib6j4xhwxdxx58nzc06gw7ci7vga03vgj1z1bnklamb0b0l0k";
   };
+  lsquic = {
+    owner = "omarroth";
+    repo = "lsquic.cr";
+    rev = "v0.1.8";
+    sha256 = "1i999mxc8wvdmqdn8lz8gfz8i3mkcl1j869zy2gwrssl4fmjf70b";
+  };
   pg = {
     owner = "will";
     repo = "crystal-pg";
-    rev = "v0.18.1";
-    sha256 = "0q2ckgwmyh03cd13lw0p2h7cyqdrggml39f3hw0hx2h4a7wjl9mg";
+    rev = "v0.19.0";
+    sha256 = "19w7saa30761jxflr7r3h93al7iidlp7mw39myd0kv65bwc4gv0v";
+  };
+  pool = {
+    owner = "ysbaddaden";
+    repo = "pool";
+    rev = "v0.2.3";
+    sha256 = "00wxadhl6v82yyjl28kzmr9kv1yq6msv9dqhbsqdrdq0gg2hnvrs";
+  };
+  protodec = {
+    owner = "omarroth";
+    repo = "protodec";
+    rev = "v0.1.2";
+    sha256 = "1z7651ymjbvxrc6bgpxjbslm0agzd0pwvx1x8rbic2qdmzhfs21r";
   };
   radix = {
     owner = "luislavena";
@@ -38,7 +56,7 @@
   sqlite3 = {
     owner = "crystal-lang";
     repo = "crystal-sqlite3";
-    rev = "v0.13.0";
-    sha256 = "0myd9vvz40wnwl5ij1n1sva63nnmdbfv6xka5fb4y7v77l512y7c";
+    rev = "v0.14.0";
+    sha256 = "0hmfya6zj2nhyqk910hj250p5dhiw52s7pm3ykk9vlbfs4wj74mi";
   };
 }
