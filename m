From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: explicitly disable tmpfiles.d
Date: Mon, 12 Feb 2018 03:26:07 +0000
Message-ID: <34869.patch.80d5587db3d2@nixpkgs.nixlore.dev>
In-Reply-To: <34869@nixpkgs.nixlore.dev>
References: <34869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34869/commits/80d5587db3d2000a4821680b25abe6f275b3c952
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're building on a Linux with systemd, then the configure script
will attempt to autodetect it and set this flag, which will attempt to
write a file into the directory at /usr/lib/tmpfiles.d, which we may not
have permission for and may conflict with the host.
---
 pkgs/tools/security/sudo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index 5192f57582c7..1edd5b60926f 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     "--with-logpath=/var/log/sudo.log"
     "--with-iologdir=/var/log/sudo-io"
     "--with-sendmail=${sendmailPath}"
+    "--enable-tmpfiles.d=no"
   ] ++ stdenv.lib.optional withInsults [
     "--with-insults"
     "--with-all-insults"
