From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos programs: remove the default PAGER
Date: Thu, 10 Mar 2016 15:55:51 +0000
Message-ID: <13816.patch.24af5bba5733@nixpkgs.nixlore.dev>
In-Reply-To: <13816@nixpkgs.nixlore.dev>
References: <13816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13816/commits/24af5bba5733c18f15d7dcabd1a2574ae834a2a8
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a default PAGER is not necessary.
---
 nixos/modules/programs/environment.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index a35b5cc9513e..ebf52d06fd94 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -19,7 +19,6 @@ in
     environment.variables =
       { LOCATE_PATH = "/var/cache/locatedb";
         NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
-        PAGER = mkDefault "less -R";
         EDITOR = mkDefault "nano";
       };
 
