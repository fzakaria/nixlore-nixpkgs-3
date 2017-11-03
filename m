From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove the unnecessary second conditional
Date: Fri, 03 Nov 2017 21:48:36 +0000
Message-ID: <31209.patch.2ed054885b9f@nixpkgs.nixlore.dev>
In-Reply-To: <31209@nixpkgs.nixlore.dev>
References: <31209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31209/commits/2ed054885b9f52868dae3571a85bb75b3c1eddcf
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 80f794cbdde2..2445753ff045 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -296,9 +296,8 @@ stdenv.mkDerivation {
           echo ${libc_lib}/lib/32/ld-linux.so.2 > $out/nix-support/dynamic-linker-m32
         fi
 
-     if [ -n "''${dynamicLinker:-}" ]; then
-             local ldflagsBefore=(-dynamic-linker "$dynamicLinker")
-     fi
+        local ldflagsBefore=(-dynamic-linker "$dynamicLinker")
+
     '') + ''
       fi
 
