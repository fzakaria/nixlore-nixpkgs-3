From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/35] virtualbox: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:17 +0000
Message-ID: <608806.patch.50c348ec86e4@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/50c348ec86e46405331b6f0b6fe650f359b0c3f8
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/vi/virtualbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/virtualbox/package.nix b/pkgs/by-name/vi/virtualbox/package.nix
index 63b3c37fce56..b7ca658c9841 100644
--- a/pkgs/by-name/vi/virtualbox/package.nix
+++ b/pkgs/by-name/vi/virtualbox/package.nix
@@ -439,6 +439,6 @@ stdenv_32bit.mkDerivation (finalAttrs: {
       parthy
     ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = "VirtualBox";
+    mainProgram = if headless then "VBoxManage" else "VirtualBox";
   };
 })
