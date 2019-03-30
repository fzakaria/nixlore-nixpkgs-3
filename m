From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freediag: init at unstable-2019-02-18
Date: Sat, 30 Mar 2019 22:12:08 +0000
Message-ID: <58594.patch.048b1ea177d5@nixpkgs.nixlore.dev>
In-Reply-To: <58594@nixpkgs.nixlore.dev>
References: <58594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58594/commits/048b1ea177d5d5e31f616f446ecb64c9c7595bf4
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/freediag/default.nix | 29 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/freediag/default.nix

diff --git a/pkgs/applications/misc/freediag/default.nix b/pkgs/applications/misc/freediag/default.nix
new file mode 100644
index 000000000000..f602370edb12
--- /dev/null
+++ b/pkgs/applications/misc/freediag/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, fltk, libGL }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+
+  pname = "freediag";
+  version = "unstable-2019-02-18";
+
+  src = fetchFromGitHub {
+    owner = "fenugrec";
+    repo = "freediag";
+    rev = "c33eab1aa1c6840676b12eca9f0cddfdf7506523";
+    sha256 = "1gg0210rhwlfjx8dqs3ivpxcdvwhn57p228v79zz58ljnlm7766p";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [ fltk libGL ];
+
+  cmakeFlags = [ "-DBUILD_GUI=1" ];
+
+  meta = {
+    description = "Free diagnostic software for OBD-II compliant motor vehicles";
+    homepage = https://freediag.sourceforge.net/;
+    maintainers = [ maintainers.genesis ];
+    platforms = platforms.linux;
+    license = stdenv.lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 393be5eec0c3..753affdb84ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2838,6 +2838,8 @@ in
 
   freebind = callPackage ../tools/networking/freebind { };
 
+  freediag = callPackage ../applications/misc/freediag { };
+
   freeipmi = callPackage ../tools/system/freeipmi {};
 
   freetalk = callPackage ../applications/networking/instant-messengers/freetalk {
