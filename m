From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/57] paxtest: fix build and mprotect tests on aarch64-linux
Date: Sat, 26 Dec 2026 21:42:05 +0000
Message-ID: <607782.patch.9cf65482e69d@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/9cf65482e69d1059f47e7b4af26414d121a11c98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 593c76382dea5bd8c105e3b0d15bd994e1f775ae)
---
 pkgs/by-name/pa/paxtest/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paxtest/package.nix b/pkgs/by-name/pa/paxtest/package.nix
index 6b642a814f57..682e526c669c 100644
--- a/pkgs/by-name/pa/paxtest/package.nix
+++ b/pkgs/by-name/pa/paxtest/package.nix
@@ -20,10 +20,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  # https://github.com/opensrcsec/paxtest/pull/1
   postPatch = ''
+    # https://github.com/opensrcsec/paxtest/pull/1
     substituteInPlace src/Makefile.psm \
       --replace-fail 'chmod 755 ../$@' 'chmod 755 $@'
+
+    # aarch64 falls back to the x86 `ret` shellcode (SIGILL)
+    # https://github.com/opensrcsec/paxtest/pull/2
+    substituteInPlace src/shellcode.h \
+      --replace-fail '#elif defined(__arm__) && !defined(__arch64__)' '#elif defined(__aarch64__)
+    #define SHELLCODE_RETURN "\xc0\x03\x5f\xd6"
+    #elif defined(__arm__) && !defined(__arch64__)'
+
+    # chpax fails on aarch64, setting PaX flags is best effort anyway
+    # https://hydra.nixos.org/build/352872657/step/2/log
+    echo 'exit 0' >> contrib/setpaxflags
   '';
 
   makefile = "Makefile.psm";
