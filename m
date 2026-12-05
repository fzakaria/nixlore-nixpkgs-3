From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] openssl: fix build on e2k
Date: Sat, 05 Dec 2026 09:45:02 +0000
Message-ID: <597868.patch.8ab0e5fb9525@nixpkgs.nixlore.dev>
In-Reply-To: <597868@nixpkgs.nixlore.dev>
References: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868/commits/8ab0e5fb9525dae95416aa109d081a36c3baace2
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094502.9QFoOsrzBNcOBooY_V7aoK4RkCNWosi-S0ll7a8dtvg@z>

---
 pkgs/development/libraries/openssl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 8342e6ddf31d..865c4ea3d998 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -242,7 +242,8 @@ let
       ]
       # tests are not being installed, it makes no sense
       # to build them if check is disabled, e.g. on cross.
-      ++ lib.optional (!finalAttrs.finalPackage.doCheck) "disable-tests";
+      ++ lib.optional (!finalAttrs.finalPackage.doCheck) "disable-tests"
+      ++ lib.optional (stdenv.hostPlatform.isElbrus) "no-async";
 
       makeFlags = [
         "MANDIR=$(man)/share/man"
