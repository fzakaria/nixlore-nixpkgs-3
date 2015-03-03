From: "Merlin Gaillard" <mirdhyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] new package: heroku-toolbelt
Date: Tue, 03 Mar 2015 18:25:08 +0000
Message-ID: <6649.patch.2318deffc6a5@nixpkgs.nixlore.dev>
In-Reply-To: <6649@nixpkgs.nixlore.dev>
References: <6649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6649/commits/2318deffc6a559fd1cbb2f85dcfbdd1217401df4
X-GitHub-Login: mirdhyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../tools/heroku-toolbelt/default.nix         | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/heroku-toolbelt/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 75fdb60e84b2..0a2768e55b21 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -120,6 +120,7 @@
   meditans = "Carlo Nucera <meditans@gmail.com>";
   meisternu = "Matt Miemiec <meister@krutt.org>";
   michelk = "Michel Kuhlmann <michel@kuhlmanns.info>";
+  mirdhyn = "Merlin Gaillard <mirdhyn@gmail.com>";
   modulistic = "Pablo Costa <modulistic@gmail.com>";
   mornfall = "Petr Ročkai <me@mornfall.net>";
   MP2E = "Cray Elliott <MP2E@archlinux.us>";
diff --git a/pkgs/development/tools/heroku-toolbelt/default.nix b/pkgs/development/tools/heroku-toolbelt/default.nix
new file mode 100644
index 000000000000..8faaa86ba011
--- /dev/null
+++ b/pkgs/development/tools/heroku-toolbelt/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, ruby }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+  name = "heroku-toolbelt-3.28.2";
+
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/assets.heroku.com/heroku-client/heroku-client.tgz";
+    sha256 = "adad5df72dcaf19f4c1ffa6fdba483fd0cf2b5d74bd43cfa870afb44709a3ab0";
+  };
+
+  buildInputs = [ ruby ];
+
+    installPhase = '' 
+      mkdir -p $out
+      cp -prvd * $out/
+    '';
+
+  meta = {
+    homepage = "https://toolbelt.heroku.com";
+    description = "Everything you need to get started using Heroku";
+    maintainers = with maintainers; [ mirdhyn ];
+    license = licenses.mit;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fba5857cfb4c..1bd0124f241d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13760,4 +13760,6 @@ let
 
   hbase = callPackage ../servers/hbase {};
 
+  heroku-toolbelt = callPackage ../development/tools/heroku-toolbelt {};
+
 }; in self; in pkgs
