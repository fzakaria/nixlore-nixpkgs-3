From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rustPlatform_1_31: init rustPlatform_1_31 attribute
Date: Mon, 18 Mar 2019 17:06:16 +0000
Message-ID: <57861.patch.a8e8de9e7134@nixpkgs.nixlore.dev>
In-Reply-To: <57861@nixpkgs.nixlore.dev>
References: <57861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57861/commits/a8e8de9e7134ba44e19f77b42a70b525a0178a41
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rust_1_31 did exist already but the rustPlatform attrset was still
missing.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71f43194538a..cc673de4019f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7251,6 +7251,7 @@ with pkgs;
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
   rustPlatform = recurseIntoAttrs (makeRustPlatform rust);
+  rustPlatform_1_31 = recurseIntoAttrs (makeRustPlatform rust_1_31);
 
   makeRustPlatform = rust: lib.fix (self:
     let
