From: "faetalize" <oss@faetalize.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waytator: only include English OCR data
Date: Mon, 30 Nov 2026 20:24:06 +0000
Message-ID: <595779.patch.a85c5c589116@nixpkgs.nixlore.dev>
In-Reply-To: <595779@nixpkgs.nixlore.dev>
References: <595779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595779/commits/a85c5c589116e9f7565a2e27134f53f0d3e932ac
X-GitHub-Login: faetalize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytator/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index feef3f09509f..0399c50e26f2 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -73,7 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
             wl-clipboard
             gifski
           ]
-          ++ lib.optional enableOcr tesseract
+          # waytator only runs tesseract in English
+          ++ lib.optional enableOcr (tesseract.override { enableLanguages = [ "eng" ]; })
         )
       }
   '';
