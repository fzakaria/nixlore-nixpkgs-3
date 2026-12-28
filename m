From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.libgcc: fix build with Clang 23
Date: Mon, 28 Dec 2026 01:37:32 +0000
Message-ID: <608291.patch.de0a2bdc22b3@nixpkgs.nixlore.dev>
In-Reply-To: <608291@nixpkgs.nixlore.dev>
References: <608291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608291/commits/de0a2bdc22b3c80a9f8498a546e84b8fe58573ac
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/freebsd/pkgs/libgcc.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libgcc.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libgcc.nix
index 22e2f32bf868..eb73c040b6c5 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libgcc.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libgcc.nix
@@ -30,6 +30,13 @@ mkDerivation {
     libcMinimal
   ];
 
+  # Clang 23 checks the format of uint64_t addresses in libunwind.
+  postPatch = ''
+    substituteInPlace contrib/llvm-project/libunwind/src/CompactUnwinder.hpp \
+      --replace-fail '#include <stdint.h>' '#include <inttypes.h>' \
+      --replace-fail '0x%llX"' '0x%" PRIX64'
+  '';
+
   preBuild = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -B${csu}/lib"
   ''
