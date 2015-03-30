From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] electrum: use config
Date: Mon, 30 Mar 2015 22:18:53 +0000
Message-ID: <7094.patch.fdf78917deae@nixpkgs.nixlore.dev>
In-Reply-To: <7094@nixpkgs.nixlore.dev>
References: <7094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7094/commits/fdf78917deaedf74ad0baffedba9f4ed8f4b2e9a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a5c1e39941b..b4eefd2137f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9939,7 +9939,9 @@ let
 
   ekho = callPackage ../applications/audio/ekho { };
 
-  electrum = callPackage ../applications/misc/electrum { };
+  electrum = callPackage ../applications/misc/electrum {
+    enableTrezor = config.electrum.enableTrezor or false;
+  };
 
   elinks = callPackage ../applications/networking/browsers/elinks { };
 
