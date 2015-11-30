From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa_drivers: build with LLVM 3.6
Date: Mon, 30 Nov 2015 22:20:25 +0000
Message-ID: <11367.patch.503e1158ca1c@nixpkgs.nixlore.dev>
In-Reply-To: <11367@nixpkgs.nixlore.dev>
References: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367/commits/503e1158ca1c915d3382005a7c9bb0eca6927ce0
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f6eb1fb3e3b..81a0e311baf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7740,6 +7740,7 @@ let
   mesa_drivers = mesaDarwinOr (
     let mo = mesa_noglu.override {
       grsecEnabled = config.grsecurity or false;
+      llvmPackages = llvmPackages_36;
     };
     in mo.drivers
   );
