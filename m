From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] Better quote variables in grep preInstall hook
Date: Sat, 27 Jul 2019 20:22:17 +0000
Message-ID: <65480.patch.3ed0aaa52dfb@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/3ed0aaa52dfb357e56b839ddf34d74823618ffd2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index 2d7bd394038e..f3ab0f6f1323 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -36,7 +36,7 @@ mkDerivation rec {
   preInstall = ''
     echo grepping for ${qtbase.out} as \$qtbase in install files inside the build directory
     grep -l -R ${qtbase.out}/lib/qt- | while read f; do
-      substituteInPlace $f --replace ${qtbase.out} $out
+      substituteInPlace "$f" --replace ${qtbase.out} ${placeholder "out"}
     done || :
   '';
 
