From: "Christoph Bauer" <mail@christoph-bauer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] Fix dependencies issues of postgresql-syntax and re+base
Date: Mon, 25 May 2020 20:03:56 +0000
Message-ID: <88894.patch.d895bad12a60@nixpkgs.nixlore.dev>
In-Reply-To: <88894@nixpkgs.nixlore.dev>
References: <88894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88894/commits/d895bad12a60b88c6a463f771ee826338acaea9c
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-nix.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 6d0c93e85a56..2487ea8b07a9 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -750,4 +750,15 @@ self: super: builtins.intersectAttrs super {
     '';
   });
 
+  postgresql-syntax = super.postgresql-syntax.override {
+    rerebase = self.rerebase_1_6_1;
+  };
+
+  rerebase_1_6_1 = super.rerebase_1_6_1.override {
+    rebase = self.rebase_1_6_1;
+  };
+
+  rebase_1_6_1 = super.rebase_1_6_1.override {
+    selective = super.selective_0_4_1;
+  };
 }
