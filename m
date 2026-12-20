From: "Gareth Davidson" <gaz@bitplane.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rars-cli: enable structured attributes
Date: Sun, 20 Dec 2026 08:08:08 +0000
Message-ID: <604977.patch.3a50ab6f2291@nixpkgs.nixlore.dev>
In-Reply-To: <604977@nixpkgs.nixlore.dev>
References: <604977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604977/commits/3a50ab6f2291f3a9eb1654977ebc87ba4ed3d3f8
X-GitHub-Login: bitplane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ra/rars-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/rars-cli/package.nix b/pkgs/by-name/ra/rars-cli/package.nix
index ee15dc75ee79..35b20b0fa73f 100644
--- a/pkgs/by-name/ra/rars-cli/package.nix
+++ b/pkgs/by-name/ra/rars-cli/package.nix
@@ -12,6 +12,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rars-cli";
   version = "0.13.5";
+  __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
