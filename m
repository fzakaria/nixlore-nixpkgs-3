From: "Neil Mayhew" <neiljhmayhew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set a default value for MAIL in environment.variables
Date: Sat, 19 Mar 2016 15:17:19 +0000
Message-ID: <14051.patch.a62090f23998@nixpkgs.nixlore.dev>
In-Reply-To: <14051@nixpkgs.nixlore.dev>
References: <14051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14051/commits/a62090f2399878d49b25f970b82fe8d49f28a7fb
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/environment.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index a35b5cc9513e..82e7e297befd 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -21,6 +21,7 @@ in
         NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
         PAGER = mkDefault "less -R";
         EDITOR = mkDefault "nano";
+        MAIL = mkDefault "/var/mail/$USER";
       };
 
     environment.profiles =
