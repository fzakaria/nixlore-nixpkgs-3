From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zxing-cpp: use GitHub releases for updates
Date: Thu, 17 Dec 2026 19:38:27 +0000
Message-ID: <603900.patch.99856637442b@nixpkgs.nixlore.dev>
In-Reply-To: <603900@nixpkgs.nixlore.dev>
References: <603900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603900/commits/99856637442bef3ba3f5562e8fc22cac26d7327a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 pkgs/by-name/zx/zxing-cpp/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 03fe6e78cf09..14da33287b7e 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -70,7 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
         package = finalAttrs.finalPackage;
       };
     };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [ "--use-github-releases" ];
+    };
   };
 
   __structuredAttrs = true;
