From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nfs-utils: use --replace-fail
Date: Fri, 25 Dec 2026 19:25:16 +0000
Message-ID: <607350.patch.aa2729dccbe0@nixpkgs.nixlore.dev>
In-Reply-To: <607350@nixpkgs.nixlore.dev>
References: <607350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607350/commits/aa2729dccbe0991cc9c60776c2417f9828575a90
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 65dbbac85563..f76d1d85a308 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -95,8 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     substituteInPlace configure \
-      --replace '$dir/include/gssapi' ${lib.getDev libkrb5}/include/gssapi \
-      --replace '$dir/bin/krb5-config' ${lib.getDev libkrb5}/bin/krb5-config
+      --replace-fail '$dir/include/gssapi' ${lib.getDev libkrb5}/include/gssapi \
+      --replace-fail '$dir/bin/krb5-config' ${lib.getDev libkrb5}/bin/krb5-config
   '';
 
   configureFlags = [
@@ -140,10 +140,10 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "s,^PATH=.*,PATH=$out/bin:${statdPath}," utils/statd/start-statd
 
     substituteInPlace systemd/nfs-utils.service \
-      --replace "/bin/true" "${coreutils}/bin/true"
+      --replace-fail "/bin/true" "${coreutils}/bin/true"
 
     substituteInPlace tools/nfsrahead/Makefile.in systemd/Makefile.in \
-      --replace "/usr/lib/udev/rules.d/" "$out/lib/udev/rules.d/"
+      --replace-fail "/usr/lib/udev/rules.d/" "$out/lib/udev/rules.d/"
 
     substituteInPlace utils/mount/Makefile.in \
       --replace-fail "chmod 4711" "chmod 0711"
