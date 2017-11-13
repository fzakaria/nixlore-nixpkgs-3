From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] haskell-ltk: fix build by providing haskell-gi-overloading-0.0
Date: Mon, 13 Nov 2017 04:21:48 +0000
Message-ID: <31585.patch.8838d8b7e246@nixpkgs.nixlore.dev>
In-Reply-To: <31585@nixpkgs.nixlore.dev>
References: <31585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31585/commits/8838d8b7e246e46728cb694edde157aed79208b1
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/pull/30462.

(cherry picked from commit d2f9dc4a3b79c575618b09f239c0ec3e26a371d7)
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 202cd9043936..8c3c9691ba36 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -916,4 +916,7 @@ self: super: {
   # https://github.com/jwiegley/hnix/issues/65
   hnix = super.hnix.override { data-fix = self.data-fix_0_0_7; };
 
+  # Build with gi overloading feature disabled.
+  ltk = super.ltk.overrideScope (self: super: { haskell-gi-overloading = self.haskell-gi-overloading_0_0; });
+
 }
