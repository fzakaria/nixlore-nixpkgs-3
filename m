From: "tekeri" <47343275+tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pbis: fix build
Date: Thu, 23 Jan 2020 10:34:31 +0000
Message-ID: <78351.patch.4b475173cb58@nixpkgs.nixlore.dev>
In-Reply-To: <78351@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351/commits/4b475173cb584a419c485786cfadeab1070093be
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pbis/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/pbis/default.nix b/pkgs/tools/security/pbis/default.nix
index 176ef7f7616b..18f3497c8d7a 100644
--- a/pkgs/tools/security/pbis/default.nix
+++ b/pkgs/tools/security/pbis/default.nix
@@ -38,10 +38,10 @@ stdenv.mkDerivation rec {
   configureScript = ''../configure'';
   configureFlags = [
     "CFLAGS=-O"
-    "--docdir=${placeholder "prefix"}/share/doc"
-    "--mandir=${placeholder "prefix"}/share/doc/man"
-    "--datadir=${placeholder "prefix"}/share"
-    "--lw-initdir=${placeholder "prefix"}/etc/init.d"
+    "--docdir=${placeholder "out"}/share/doc"
+    "--mandir=${placeholder "out"}/share/doc/man"
+    "--datadir=${placeholder "out"}/share"
+    "--lw-initdir=${placeholder "out"}/etc/init.d"
     "--selinux=no" # NixOS does not support SELinux
     "--build-isas=x86_64" # [lwbase] endianness (host/x86_32): [lwbase] ERROR: could not determine endianness
     "--fail-on-warn=no"
