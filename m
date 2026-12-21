From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] systemd: enable strictDeps
Date: Mon, 21 Dec 2026 06:14:47 +0000
Message-ID: <605356.patch.afec03058dd3@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/afec03058dd3f67f09a56c9ee0e9444d8cb7769d
X-GitHub-Login: iamanaws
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
