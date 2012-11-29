From: "Ambrus Kaposi" <kaposi.ambrus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create a symbolic link to cups/lib so that gutenprintBin can be specified as a driver in services.printing.drivers in /etc/nixos/configuration.nix
Date: Thu, 29 Nov 2012 14:56:25 +0000
Message-ID: <204.patch.ba5ee82ba0e0@nixpkgs.nixlore.dev>
In-Reply-To: <204@nixpkgs.nixlore.dev>
References: <204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204/commits/ba5ee82ba0e0f876285ac14f3c258885a6df94d4
X-GitHub-Login: akaposi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/gutenprint/bin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/drivers/gutenprint/bin.nix b/pkgs/misc/drivers/gutenprint/bin.nix
index d78e1674d871..1def4b7d1c92 100644
--- a/pkgs/misc/drivers/gutenprint/bin.nix
+++ b/pkgs/misc/drivers/gutenprint/bin.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation {
       patchelf --interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" \
           --set-rpath $libPath $p
     done
+    
+    mkdir $out/lib
+    ln -s $out/cups/lib $out/lib/cups
   '';
 
   meta = {
