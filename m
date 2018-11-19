From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add pkgconf
Date: Mon, 19 Nov 2018 18:51:52 +0000
Message-ID: <50771.patch.1ada6857e668@nixpkgs.nixlore.dev>
In-Reply-To: <50771@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771/commits/1ada6857e668653b6bfcc59988a922e0fc0fc6a4
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/pkgconf/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/misc/pkgconf/default.nix

diff --git a/pkgs/development/tools/misc/pkgconf/default.nix b/pkgs/development/tools/misc/pkgconf/default.nix
new file mode 100644
index 000000000000..629f01685888
--- /dev/null
+++ b/pkgs/development/tools/misc/pkgconf/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit, automake, autoconf, libtool }:
+
+# with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "pkgconf-1.5.4";
+
+  src = fetchgit {
+    url = "https://git.dereferenced.org/pkgconf/pkgconf.git";
+    rev = "74133eda31bc1ed5947b4a3a854001e320b6c1fe";
+    sha256 = "159fxbwm5shz8p95jp28wrjvinlhmp42dy60pqg34psjn41wq1q4";
+  };
+
+  buildInputs = [ automake autoconf libtool ];
+
+  preConfigurePhases = ["autogenPhase"];
+
+  autogenPhase = ''
+    ./autogen.sh
+  '';
+
+  #meta = {
+  #  description = "TODO";
+  #  homepage = "TODO";
+  #  platforms = "TODO";
+  #  license = "TODO";
+  #};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4095658a38ec..fa03b96069fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8801,9 +8801,12 @@ with pkgs;
 
   pmccabe = callPackage ../development/tools/misc/pmccabe { };
 
+  pkgconf = callPackage ../development/tools/misc/pkgconf {};
+
   pkgconfig = callPackage ../development/tools/misc/pkgconfig {
     fetchurl = fetchurlBoot;
   };
+
   pkgconfigUpstream = lowPrio (pkgconfig.override { vanilla = true; });
 
   postiats-utilities = callPackage ../development/tools/postiats-utilities {};
