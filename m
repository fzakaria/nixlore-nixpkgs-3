From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Adding keychain, a {ssh,gpg}-agent frontend
Date: Tue, 03 Sep 2013 19:19:47 +0000
Message-ID: <908.patch.a950805f770c@nixpkgs.nixlore.dev>
In-Reply-To: <908@nixpkgs.nixlore.dev>
References: <908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/908/commits/a950805f770c091fb3313c0478ea2946d390d6ec
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keychain/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/applications/misc/keychain/default.nix

diff --git a/pkgs/applications/misc/keychain/default.nix b/pkgs/applications/misc/keychain/default.nix
new file mode 100644
index 000000000000..39ba8253da66
--- /dev/null
+++ b/pkgs/applications/misc/keychain/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchurl, pkgconfig, lib }:
+
+stdenv.mkDerivation rec {
+  name = "keychain-2.7.1";
+
+  src = fetchurl {
+    url = http://www.funtoo.org/archive/keychain/keychain-2.7.1.tar.bz2;
+    sha256 = "1107fe3f78f6429d4861d64c5666f068f159326d22ab80a8ed0948cb25375191";
+  };
+
+  meta = {
+    description = "Keychain helps you to manage ssh and GPG keys in a convenient and secure manner.";
+    homepage = "https://github.com/funtoo/keychain";
+    licenses = [ "GPLv2" ];
+    maintainers = [ lib.maintainers.edwtjo ];
+    platforms = with stdenv.lib.platforms; linux;
+  }
+}
