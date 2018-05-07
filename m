From: "Roland Koebler" <rk@simple-is-better.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] i3lock-color: fix manpage and rename pam.d-file
Date: Mon, 07 May 2018 09:37:19 +0000
Message-ID: <40095.patch.d301d1a23192@nixpkgs.nixlore.dev>
In-Reply-To: <40095@nixpkgs.nixlore.dev>
References: <40095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40095/commits/d301d1a231922e5ced029c7476c65d12c0b920e8
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

complete name-change from i3lock to i3lock-color:

- rename /etc/pam.d/i3lock to /etc/pam.d/i3lock-color
- change "i3lock" to "i3lock-color" everywhere in the manpage
---
 pkgs/applications/window-managers/i3/lock-color.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
index a9d1328a1c75..ffcaac726c86 100644
--- a/pkgs/applications/window-managers/i3/lock-color.nix
+++ b/pkgs/applications/window-managers/i3/lock-color.nix
@@ -25,8 +25,9 @@ stdenv.mkDerivation rec {
   installFlags = "PREFIX=\${out} SYSCONFDIR=\${out}/etc MANDIR=\${out}/share/man";
   postInstall = ''
     mv $out/bin/i3lock $out/bin/i3lock-color
+    mv $out/etc/pam.d/i3lock $out/etc/pam.d/i3lock-color
     mv $out/share/man/man1/i3lock.1 $out/share/man/man1/i3lock-color.1
-    sed -i 's/^\.B i3lock$/.B i3lock-color/' $out/share/man/man1/i3lock-color.1
+    sed -i 's/\(^\|\s\|"\)i3lock\(\s\|$\)/\1i3lock-color\2/g' $out/share/man/man1/i3lock-color.1
   '';
   meta = with stdenv.lib; {
     description = "A simple screen locker like slock";
