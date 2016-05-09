From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] actually load custom config
Date: Mon, 09 May 2016 09:03:56 +0000
Message-ID: <15315.patch.4995f1826fbe@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/4995f1826fbe1bfbc64fc481f0ee397ba3442ae4
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/mongodb.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/flyingcircus/roles/mongodb.nix b/nixos/modules/flyingcircus/roles/mongodb.nix
index 4523d68c478f..66f3ceeccda2 100644
--- a/nixos/modules/flyingcircus/roles/mongodb.nix
+++ b/nixos/modules/flyingcircus/roles/mongodb.nix
@@ -35,6 +35,7 @@ in
   services.mongodb.extraConfig =
     ''
     ipv6 = true
+    ${local_config}
     '';
 
     users.users.mongodb = {
