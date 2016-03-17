From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/44] Split consecutive merge operators to simplify the identification of extend functions.
Date: Thu, 17 Mar 2016 21:35:59 +0000
Message-ID: <14000.patch.ae0471b737c2@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/ae0471b737c28aa046934058fc8b984ecf87ba39
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 135ec2a49d29..acce228ddfff 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -128,7 +128,10 @@ let
 
       aliases = import ./aliases.nix self;
 
-      pkgs_6 = helperFunctions // stdenvDefault // self // aliases;
+      pkgs_3 = helperFunctions;
+      pkgs_4 = pkgs_3 // stdenvDefault;
+      pkgs_5 = pkgs_4 // self;
+      pkgs_6 = pkgs_5 // aliases;
 
       pkgs_7 = pkgs_6 // overrider pkgs pkgs_6;
 
