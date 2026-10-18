From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] maa-cli: allow local networking for tests on Darwin
Date: Sun, 18 Oct 2026 21:40:25 +0000
Message-ID: <575756.patch.12c5900c065d@nixpkgs.nixlore.dev>
In-Reply-To: <575756@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756/commits/12c5900c065dc240ce2d89e64556fa7526168289
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 pkgs/by-name/ma/maa-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/maa-cli/package.nix b/pkgs/by-name/ma/maa-cli/package.nix
index 91448a2fcc46..3eda59bf0d5d 100644
--- a/pkgs/by-name/ma/maa-cli/package.nix
+++ b/pkgs/by-name/ma/maa-cli/package.nix
@@ -37,6 +37,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ git ];
 
+  # Tests run local HTTP servers on 127.0.0.1.
+  __darwinAllowLocalNetworking = true;
+
   # https://github.com/MaaAssistantArknights/maa-cli/pull/126
   buildNoDefaultFeatures = true;
   buildFeatures = [ "git2" ];
