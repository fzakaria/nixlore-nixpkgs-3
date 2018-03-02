From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] haskell-weeder: add overrides to fix build
Date: Fri, 02 Mar 2018 09:02:40 +0000
Message-ID: <36204.patch.7de7ccb24e8f@nixpkgs.nixlore.dev>
In-Reply-To: <36204@nixpkgs.nixlore.dev>
References: <36204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36204/commits/7de7ccb24e8fe219f9291c7b94982420e59f5a3c
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 139e71dc7cfd..f5f3f7fc1fad 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -937,6 +937,7 @@ self: super: {
   path_0_6_1 = dontCheck super.path_0_6_1;
   quickcheck-instances_0_3_16_1 = super.quickcheck-instances_0_3_16_1.override { QuickCheck = self.QuickCheck_2_11_3; };
   unliftio_0_2_4_0 = super.unliftio_0_2_4_0.override { unliftio-core = self.unliftio-core_0_1_1_0; };
+  weeder = super.weeder.override { extra = self.extra_1_6_4; };
   yaml_0_8_28 = (dontCheck super.yaml_0_8_28).override { aeson = self.aeson_1_2_4_0; };
 
   stack = (super.stack.overrideScope (self: super: {
