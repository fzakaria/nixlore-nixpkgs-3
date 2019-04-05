From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] autodump: pulling package when programs.autojump.enable is true
Date: Fri, 05 Apr 2019 08:56:52 +0000
Message-ID: <58999.patch.8e4e54b25bf9@nixpkgs.nixlore.dev>
In-Reply-To: <58999@nixpkgs.nixlore.dev>
References: <58999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58999/commits/8e4e54b25bf9d1de4a5e6aff7d8750572f757d7d
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bca7385139771082f8c89f3f1d4a067bbda3f59)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 nixos/modules/programs/autojump.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/autojump.nix b/nixos/modules/programs/autojump.nix
index 229ac212e403..9fc8382a7541 100644
--- a/nixos/modules/programs/autojump.nix
+++ b/nixos/modules/programs/autojump.nix
@@ -29,5 +29,6 @@ in
 
   config = mkIf cfg.enable {
     environment.pathsToLink = [ "/share/autojump" ];
+    environment.systemPackages = [ pkgs.autojump ];
   };
 }
