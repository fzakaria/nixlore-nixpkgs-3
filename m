From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl88x2bu: 0-unstable-2026-12-04 -> 0-unstable-2026-12-31
Date: Sat, 02 Jan 2027 15:00:40 +0000
Message-ID: <610650.patch.78f1551a03bd@nixpkgs.nixlore.dev>
In-Reply-To: <610650@nixpkgs.nixlore.dev>
References: <610650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610650/commits/78f1551a03bd71980e5d59e33455cd15922d2293
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new upstream commit adds support for Linux 7.4 (cfg80211 key_type
argument in the key callbacks).

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit fdac41bbb3aef36b0c041726da4c6bc772fd6790)
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index 3e5e8b63fc3d..0c2afb5b94f6 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "0-unstable-2026-12-04";
+  version = "0-unstable-2026-12-31";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "RinCat";
     repo = "RTL88x2BU-Linux-Driver";
-    rev = "dbbd779cd59bcb65c2dd8e88182de810d27be1fd";
-    hash = "sha256-J8dOZbwuoR0SEYr0MY7SZhOoqSwD5pFdfuAdoF91ihs=";
+    rev = "3575fc412fdde42124169e00821f6bc1b1118eab";
+    hash = "sha256-cYhJd5ocZJvXDi7AxJKaXL+OGfe4o7LW1vtw90B7hvM=";
   };
 
   prePatch = ''
