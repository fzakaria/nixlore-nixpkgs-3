From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Removes .desktop file from targets
Date: Fri, 26 May 2017 08:57:22 +0000
Message-ID: <26114.patch.ff4ca50d568a@nixpkgs.nixlore.dev>
In-Reply-To: <26114@nixpkgs.nixlore.dev>
References: <26114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26114/commits/ff4ca50d568a94e392275759c2df9c2e309504d4
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exposing the .desktop file via the targets is the wrong way, because
the kdeWrapper wraps all the files in the targets.
---
 pkgs/applications/misc/yakuake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/yakuake/default.nix b/pkgs/applications/misc/yakuake/default.nix
index c8fa02ac8179..a70b4be287c5 100644
--- a/pkgs/applications/misc/yakuake/default.nix
+++ b/pkgs/applications/misc/yakuake/default.nix
@@ -58,6 +58,6 @@ in
 kdeWrapper
 {
   inherit unwrapped;
-  targets = [ "bin/yakuake" "share/applications/org.kde.yakuake.desktop" ];
+  targets = [ "bin/yakuake" ];
   paths = [ konsole.unwrapped ];
 }
