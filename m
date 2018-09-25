From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autodump: pulling package when programs.autojump.enable is true
Date: Tue, 25 Sep 2018 14:52:30 +0000
Message-ID: <47334.patch.0bca73851397@nixpkgs.nixlore.dev>
In-Reply-To: <47334@nixpkgs.nixlore.dev>
References: <47334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47334/commits/0bca7385139771082f8c89f3f1d4a067bbda3f59
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
