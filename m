From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sendxmpp-rs: Init at unstable-2019-03-02
Date: Sun, 28 Jul 2019 23:22:39 +0000
Message-ID: <65534.patch.82b39e265c52@nixpkgs.nixlore.dev>
In-Reply-To: <65534@nixpkgs.nixlore.dev>
References: <65534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65534/commits/82b39e265c52d8a74a9589fb9220c888c5aa8d1f
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sendxmpp-rs/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/networking/sendxmpp-rs/default.nix

diff --git a/pkgs/tools/networking/sendxmpp-rs/default.nix b/pkgs/tools/networking/sendxmpp-rs/default.nix
new file mode 100644
index 000000000000..c5b76fac6b28
--- /dev/null
+++ b/pkgs/tools/networking/sendxmpp-rs/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, rustPlatform, pkgconfig, openssl, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage {
+  pname = "sendxmpp-rs";
+  version = "unstable-2019-03-02";
+
+  src = fetchFromGitHub {
+    owner = "moparisthebest";
+    repo = "sendxmpp-rs";
+    rev = "37b5efd4b62c416e6f47f44ab57a42b61ee3dbcb";
+    sha256 = "0x847xla6655z587jinbk9msp1l3w4pnq2kxpmm1al7g128j9n1y";
+  };
+
+  nativeBuildInputs = [ pkgconfig openssl ];
+  cargoSha256 = "0qiwrq44f388vx3gww65b1im2xfv6q8sph9608bq5xghp9qfjn69";
+
+  meta = with stdenv.lib; {
+    description = "sendxmpp in rust";
+    homepage = "https://github.com/moparisthebest/sendxmpp-rs";
+    license = licenses.gpl3;
+    maintainers = [ ajs124 das_j ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6903fc15ef11..015a21201207 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5897,6 +5897,8 @@ in
 
   seexpr = callPackage ../development/compilers/seexpr { };
 
+  sendxmpp-rs = callPackage ../tools/networking/sendxmpp-rs { };
+
   setroot = callPackage  ../tools/X11/setroot { };
 
   setserial = callPackage ../tools/system/setserial { };
