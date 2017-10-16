From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ltk: jailbreak to remove specific dependency to haskell-gi-overloading_0_0
Date: Mon, 16 Oct 2017 08:25:11 +0000
Message-ID: <30462.patch.f171ce513156@nixpkgs.nixlore.dev>
In-Reply-To: <30462@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462/commits/f171ce513156b322e3c2093c79a7d02e52d748f4
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a439edecf0d6..b12203869d1f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -973,4 +973,7 @@ self: super: {
   amqp-utils = super.amqp-utils.override {
     amqp = dontCheck super.amqp_0_18_1;
   };
+
+  # depends on haskell-gi-overloading-0.0
+  ltk = doJailbreak super.ltk;
 }
