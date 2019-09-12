From: "Nazarii Bardiuk" <nazarii@bardiuk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dontWrapQtApps, keepassxc is wrapped manually
Date: Thu, 12 Sep 2019 20:47:05 +0000
Message-ID: <68615.patch.d077f397d8cc@nixpkgs.nixlore.dev>
In-Reply-To: <68615@nixpkgs.nixlore.dev>
References: <68615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68615/commits/d077f397d8ccaef278981b830ef2a6b6736dca29
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/community.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index 7677fb9a516a..813e511553c2 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -103,6 +103,7 @@ mkDerivation rec {
   ++ stdenv.lib.optional withKeePassKeeShareSecure quazip
   ++ stdenv.lib.optional stdenv.isDarwin qtmacextras;
 
+  dontWrapQtApps = true;
   preFixup = if stdenv.isDarwin then ''
     wrapQtApp $out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC
   '' else ''
