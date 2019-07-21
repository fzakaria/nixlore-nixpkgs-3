From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Signal static build option in makeStaticLibraries
Date: Sun, 21 Jul 2019 06:08:24 +0000
Message-ID: <65213.patch.3c12ae1d35a6@nixpkgs.nixlore.dev>
In-Reply-To: <65213@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213/commits/3c12ae1d35a6f71310928aa2c752b5fdd5e96604
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag can replace the extra static parameter to packages that
don't work automatically with this adapter.
---
 pkgs/stdenv/adapters.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 8ece43f87b0f..0409bf1104b2 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -62,6 +62,7 @@ rec {
         ];
         mesonFlags = (args.mesonFlags or []) ++ [ "-Ddefault_library=static" ];
       });
+      static = true;
     };
 
   /* Modify a stdenv so that the specified attributes are added to
