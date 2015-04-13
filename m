From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] kf58: fix another inherited typo
Date: Mon, 13 Apr 2015 16:25:22 +0000
Message-ID: <7363.patch.e1700c856c68@nixpkgs.nixlore.dev>
In-Reply-To: <7363@nixpkgs.nixlore.dev>
References: <7363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7363/commits/e1700c856c68097bf18f702f9f638229f964cca2
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks-5.8/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks-5.8/default.nix b/pkgs/development/libraries/kde-frameworks-5.8/default.nix
index 30498283f08b..03f2ec46e6c8 100644
--- a/pkgs/development/libraries/kde-frameworks-5.8/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.8/default.nix
@@ -112,7 +112,7 @@ let
             ./extra-cmake-modules/0001-extra-cmake-modules-paths.patch
           ];
         meta =
-          let inherit (parseDrvName super.extra-cmake-modules.name) version; in
+          let inherit (builtins.parseDrvName super.extra-cmake-modules.name) version; in
           {
             license = with stdenv.lib.licenses; [ bsd2 ];
             platforms = stdenv.lib.platforms.linux;
