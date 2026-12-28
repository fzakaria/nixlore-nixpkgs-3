From: "ikv-ops" <318272516+ikv-ops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripgrep: enable LTO
Date: Mon, 28 Dec 2026 13:39:11 +0000
Message-ID: <608493.patch.9ad2e8bd0d68@nixpkgs.nixlore.dev>
In-Reply-To: <608493@nixpkgs.nixlore.dev>
References: <608493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608493/commits/9ad2e8bd0d68bf52dc722773ad5628f897667312
X-GitHub-Login: ikv-ops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripgrep/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ri/ripgrep/package.nix b/pkgs/by-name/ri/ripgrep/package.nix
index 358220f0495e..a41c3fddf496 100644
--- a/pkgs/by-name/ri/ripgrep/package.nix
+++ b/pkgs/by-name/ri/ripgrep/package.nix
@@ -41,6 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = lib.optional withPCRE2 "pcre2";
 
+  env = {
+    CARGO_PROFILE_RELEASE_LTO = "fat";
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
+  };
+
   postFixup = lib.optionalString canRunRg ''
     ${rg} --generate man > rg.1
     installManPage rg.1
