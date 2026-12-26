From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/wrappers: move -static-pie comment out of Bash to Nix
Date: Sat, 26 Dec 2026 18:21:12 +0000
Message-ID: <607723.patch.9e9db8e7c8ed@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723/commits/9e9db8e7c8ed5523149c92b20f23d7e5cb161ae8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226182112.O01Qstz4sihSYLxHRJFJNbjMBdwrfk0iubeG_N-gwds@z>

---
 nixos/modules/security/wrappers/wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index 69b55e77fe0d..0b54579dc634 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -30,10 +30,10 @@ stdenv.mkDerivation {
   );
   dontStrip = debug;
   installPhase =
+    # Until something like https://github.com/NixOS/nixpkgs/pull/515233 is
+    # done, hack in static-pie for ASLR. -static is typically appended to in
+    # makeStaticBinaries adapter, so override it entirely.
     lib.optionalString (stdenv.hostPlatform.isStatic) ''
-      # Until something like https://github.com/NixOS/nixpkgs/pull/515233 is done,
-      # hack in static-pie for ASLR. -static is typically appended to in makeStaticBinaries
-      # adapter, so override it entirely.
       export NIX_CFLAGS_LINK="-static-pie"
     ''
     + ''
