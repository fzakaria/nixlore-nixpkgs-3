From: "Mike Sperber" <sperber@deinprogramm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Unbreak Mac OS X build of OpenSSL 1.0.2.
Date: Mon, 22 Jun 2015 11:29:37 +0000
Message-ID: <8456.patch.008df6f162ab@nixpkgs.nixlore.dev>
In-Reply-To: <8456@nixpkgs.nixlore.dev>
References: <8456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8456/commits/008df6f162abafa355e213fac9c3ed7c421c7731
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin-arch.patch that was needed for previous releases doesn't
apply, and also doesn't work anymore.  It builds fine without.
---
 pkgs/development/libraries/openssl/1.0.2.x.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/openssl/1.0.2.x.nix b/pkgs/development/libraries/openssl/1.0.2.x.nix
index 528674401919..e5237515f200 100644
--- a/pkgs/development/libraries/openssl/1.0.2.x.nix
+++ b/pkgs/development/libraries/openssl/1.0.2.x.nix
@@ -31,9 +31,7 @@ let
     ++ stdenv.lib.optionals (stdenv.system == "x86_64-kfreebsd-gnu")
         [ ./gnu.patch
           ./kfreebsd-gnu.patch
-        ]
-
-    ++ stdenv.lib.optional isDarwin ./darwin-arch.patch;
+        ];
 
   extraPatches = stdenv.lib.optional stdenv.isCygwin ./1.0.1-cygwin64.patch;
 in
