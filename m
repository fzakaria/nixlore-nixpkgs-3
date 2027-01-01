From: "Mark Ellis" <m@rkellis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] meta-cli: enable __structuredAttrs
Date: Fri, 01 Jan 2027 12:32:13 +0000
Message-ID: <610131.patch.69d2b9121e77@nixpkgs.nixlore.dev>
In-Reply-To: <610131@nixpkgs.nixlore.dev>
References: <610131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610131/commits/69d2b9121e77a5951ebe7fae61ea50910a87ff5a
X-GitHub-Login: markwellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6.3-astra)
---
 pkgs/by-name/me/meta-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/meta-cli/package.nix b/pkgs/by-name/me/meta-cli/package.nix
index b2d3d3d3dc80..60e408121297 100644
--- a/pkgs/by-name/me/meta-cli/package.nix
+++ b/pkgs/by-name/me/meta-cli/package.nix
@@ -14,6 +14,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "meta-cli";
   version = "0.4.2";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gitkb";
