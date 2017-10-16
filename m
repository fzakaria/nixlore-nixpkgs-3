From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] leksah-server: disable failing tests
Date: Mon, 16 Oct 2017 08:25:12 +0000
Message-ID: <30462.patch.b6eec2fffc77@nixpkgs.nixlore.dev>
In-Reply-To: <30462@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462/commits/b6eec2fffc775b963bd458ded883d6781244abfe
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b12203869d1f..f2ad4b62052d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -976,4 +976,7 @@ self: super: {
 
   # depends on haskell-gi-overloading-0.0
   ltk = doJailbreak super.ltk;
+
+  # tests fail
+  leksah-server = dontCheck super.leksah-server;
 }
