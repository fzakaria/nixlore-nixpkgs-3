From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] Make stumpwm-contrib separately available: StumpWM currently recommends installing it separately and adding to ASDF search path
Date: Mon, 02 Mar 2015 08:18:26 +0000
Message-ID: <6626.patch.4a056a27b741@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/4a056a27b741b6137a8eb483a925e36d1749bbb8
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/stumpwm/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                       | 5 ++---
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/stumpwm/default.nix b/pkgs/applications/window-managers/stumpwm/default.nix
index 03c24ff545ef..aeba6e188a9c 100644
--- a/pkgs/applications/window-managers/stumpwm/default.nix
+++ b/pkgs/applications/window-managers/stumpwm/default.nix
@@ -43,4 +43,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ _1126 ];
     platforms   = platforms.linux;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3402770b9783..909232fdf6af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10794,9 +10794,8 @@ let
 
   stp = callPackage ../applications/science/logic/stp {};
 
-  stumpwm = callPackage ../applications/window-managers/stumpwm {
-    stumpwmContrib = callPackage ../applications/window-managers/stumpwm/contrib.nix { };
-  };
+  stumpwmContrib = callPackage ../applications/window-managers/stumpwm/contrib.nix { };
+  stumpwm = callPackage ../applications/window-managers/stumpwm { };
 
   sublime = callPackage ../applications/editors/sublime { };
 
