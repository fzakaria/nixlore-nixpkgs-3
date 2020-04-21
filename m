From: "Samuel Rivas" <samuelrivas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.stylish-haskell: fix broken dependencies
Date: Tue, 21 Apr 2020 06:27:33 +0000
Message-ID: <85656.patch.171aace39d3b@nixpkgs.nixlore.dev>
In-Reply-To: <85656@nixpkgs.nixlore.dev>
References: <85656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85656/commits/171aace39d3bd3d9e68ee11b96689338bdf71b1b
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d4b8f0bd646b..2f58c13faed7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1430,6 +1430,16 @@ self: super: {
     amqp = dontCheck super.amqp_0_19_1;
   };
 
+  # HsYAML-aeson depends on a more modern version of HsYAML than the one
+  # available in stackage's LTS 14.23
+  HsYAML-aeson = unmarkBroken (super.HsYAML-aeson.override {
+    HsYAML = self.HsYAML_0_2_1_0;
+  });
+
+  stylish-haskell = (unmarkBroken super.stylish-haskell).override {
+    HsYAML = self.HsYAML_0_2_1_0;
+  };
+
   # 20.03 broken packages
 
   envy-extensible = markBroken super.envy-extensible;
