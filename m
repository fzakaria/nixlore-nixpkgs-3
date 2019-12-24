From: "Florian Franzmann" <bwlf@bandrate.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] safeclib: init at 08112019
Date: Tue, 24 Dec 2019 21:10:26 +0000
Message-ID: <76451.patch.e3af18a6cdba@nixpkgs.nixlore.dev>
In-Reply-To: <76451@nixpkgs.nixlore.dev>
References: <76451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76451/commits/e3af18a6cdbab68eec5f20d1e4d2dfc2ce36de60
X-GitHub-Login: Beowulf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/safeclib/default.nix            | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/safeclib/default.nix

diff --git a/pkgs/development/libraries/safeclib/default.nix b/pkgs/development/libraries/safeclib/default.nix
new file mode 100644
index 000000000000..087dc2504a96
--- /dev/null
+++ b/pkgs/development/libraries/safeclib/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, perl }:
+
+stdenv.mkDerivation rec {
+  pname = "safeclib";
+  version = "08112019";
+
+  src = fetchFromGitHub {
+    owner = "rurban";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "1wlr3w65q0hlisg4xkhirva0bp63y7sxg03vkvwz4vymk0xmxkgn";
+  };
+
+  buildInputs = [
+    perl
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/rurban/safeclib";
+    description = "An implementation of the secure C11 Annex K functions";
+    license = licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8986a98f8069..0180aa129f30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13935,6 +13935,8 @@ in
 
   sad = callPackage ../applications/science/logic/sad { };
 
+  safeclib = callPackage ../development/libraries/safeclib {};
+
   safefile = callPackage ../development/libraries/safefile {};
 
   sbc = callPackage ../development/libraries/sbc { };
