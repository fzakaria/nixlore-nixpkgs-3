From: "ekzyis" <ramdip.singhgill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] aflplusplus: run install checks without strictoverflow hardening
Date: Sat, 26 Dec 2026 02:43:37 +0000
Message-ID: <607477.patch.557394e0785f@nixpkgs.nixlore.dev>
In-Reply-To: <607477@nixpkgs.nixlore.dev>
References: <607477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607477/commits/557394e0785f71beaa50d8dffb756bedd2dabc6d
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The strictoverflow hardening flag makes the cc-wrapper pass
-fno-strict-overflow. With it, clang -O1 keeps signed loop exit
compares such as `i > n + 2` instead of canonicalizing them to
equality, so the value-profile pass places a different number of hooks
than test-cmplog-loops.sh expects for the or-fallback and
nested-body-break-fused cases. The flag is only dropped for the install
check; the package itself is still built with it.
---
 pkgs/tools/security/aflplusplus/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index 453b17e02c66..405264779aaf 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -223,6 +223,10 @@ let
     installCheckPhase = ''
       runHook preInstallCheck
 
+      # -fno-strict-overflow lets clang keep loop exit conditions that
+      # test-cmplog-loops.sh expects to be canonicalized at -O1
+      export NIX_HARDENING_ENABLE="''${NIX_HARDENING_ENABLE//strictoverflow/}"
+
       # replace references to tools in build directory with references to installed locations
       substituteInPlace test/test-qemu-mode.sh \
         --replace-fail '../libcompcov.so' '`$out/bin/get-afl-qemu-libcompcov-so`' \
