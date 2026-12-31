From: "vimlinuz" <vimlinuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vague-gtk-theme: enable strictDeps and structured attributes
Date: Thu, 31 Dec 2026 11:28:31 +0000
Message-ID: <609789.patch.9831f8c7cafe@nixpkgs.nixlore.dev>
In-Reply-To: <609789@nixpkgs.nixlore.dev>
References: <609789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609789/commits/9831f8c7cafee941073611c82c9411bd4595a37e
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/va/vague-gtk-theme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/va/vague-gtk-theme/package.nix b/pkgs/by-name/va/vague-gtk-theme/package.nix
index 5e2d73fe4728..c93f1098cadc 100644
--- a/pkgs/by-name/va/vague-gtk-theme/package.nix
+++ b/pkgs/by-name/va/vague-gtk-theme/package.nix
@@ -15,6 +15,9 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-eEP4r/0Kb7RyB45pSe47bHwAx40gG/3XWGlr/UB7g4g=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     runHook preInstall
 
