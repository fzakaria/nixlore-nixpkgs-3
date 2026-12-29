From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/35] klibcShrunk: remove meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:22 +0000
Message-ID: <608806.patch.73976410e52e@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/73976410e52ef309eeabbb49d23096c10b11525b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/os-specific/linux/klibc/shrunk.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/klibc/shrunk.nix b/pkgs/os-specific/linux/klibc/shrunk.nix
index 9f85cc7290c2..de5488eb3a5a 100644
--- a/pkgs/os-specific/linux/klibc/shrunk.nix
+++ b/pkgs/os-specific/linux/klibc/shrunk.nix
@@ -22,5 +22,5 @@ stdenv.mkDerivation {
   ''; # */
   allowedReferences = [ "out" ];
 
-  inherit (klibc) meta;
+  meta = builtins.removeAttrs klibc.meta [ "mainProgram" ];
 }
