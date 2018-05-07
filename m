From: "Roland Koebler" <rk@simple-is-better.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] i3lock-color: revert renaming of /etc/pam.d/i3lock
Date: Mon, 07 May 2018 09:37:20 +0000
Message-ID: <40095.patch.04ba6821ceb7@nixpkgs.nixlore.dev>
In-Reply-To: <40095@nixpkgs.nixlore.dev>
References: <40095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40095/commits/04ba6821ceb796b8a3467db56ca7a2a6745d23f5
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/lock-color.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
index ffcaac726c86..b7545d5cd1c5 100644
--- a/pkgs/applications/window-managers/i3/lock-color.nix
+++ b/pkgs/applications/window-managers/i3/lock-color.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
   installFlags = "PREFIX=\${out} SYSCONFDIR=\${out}/etc MANDIR=\${out}/share/man";
   postInstall = ''
     mv $out/bin/i3lock $out/bin/i3lock-color
-    mv $out/etc/pam.d/i3lock $out/etc/pam.d/i3lock-color
     mv $out/share/man/man1/i3lock.1 $out/share/man/man1/i3lock-color.1
     sed -i 's/\(^\|\s\|"\)i3lock\(\s\|$\)/\1i3lock-color\2/g' $out/share/man/man1/i3lock-color.1
   '';
