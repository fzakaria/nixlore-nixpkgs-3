From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd: enable strictDeps
Date: Sun, 29 Nov 2026 02:17:07 +0000
Message-ID: <594846.patch.afec03058dd3@nixpkgs.nixlore.dev>
In-Reply-To: <594846@nixpkgs.nixlore.dev>
References: <594846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594846/commits/afec03058dd3f67f09a56c9ee0e9444d8cb7769d
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 2d18eb4682eb..afff2b180f9b 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -283,6 +283,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ (lib.optional withMan "man");
   separateDebugInfo = true;
   __structuredAttrs = true;
+  strictDeps = true;
 
   hardeningDisable = lib.optionals withLibBPF [
     # breaks clang -target bpf; should be fixed to not use
