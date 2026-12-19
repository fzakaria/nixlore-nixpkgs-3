From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.nvidiaPackages: install nvngx_update.exe for proton
Date: Sat, 19 Dec 2026 03:26:07 +0000
Message-ID: <604503.patch.d2b9d082d2e1@nixpkgs.nixlore.dev>
In-Reply-To: <604503@nixpkgs.nixlore.dev>
References: <604503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604503/commits/d2b9d082d2e1d7e840efe71c29eb9cbc96be3232
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file was introduced in NVIDIA 620 and Proton tries to copy it
since e3cff01dac902f94f865751e4ba3625808af2271.

(cherry picked from commit 4ec66c6c7074e15bd1e572880dd328a46b30633b)
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 5ae6e8c0f989..c69ccaca5d91 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -103,11 +103,8 @@ installPhase() {
             fi
         fi
 
-        # Install libraries needed by Proton to support DLSS
-        for winelib in $(find . -name '*nvngx*.dll')
-        do
-            install -Dm644 -t $i/lib/nvidia/wine/ "$winelib"
-        done
+        # Install files needed by Proton to support DLSS
+        find . -name '*nvngx*' -type f -exec install -Dm644 -t $i/lib/nvidia/wine/ {} +
     done
 
 
