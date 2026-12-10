From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] fixup! mautrix-signal: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:53 +0000
Message-ID: <600133.patch.c2e82791c9e9@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/c2e82791c9e94e3f3b9f530d6a13585226b6f2bc
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-signal/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index aa89fec28be4..61fb351be3e4 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -20,6 +20,8 @@ mkMautrixBridge (finalAttrs: {
   hash = "sha256-aJYdf83/r3vX4Nmc5U6LfeZtggXzq0ohBhLOkQDTVnc=";
   vendorHash = "sha256-/mpB28RxsxtQqOB+5PlPV4/6QLLVdIGaTIows5RL2OM=";
 
+  inherit withGoolm;
+
   buildInputs = (lib.optional withGoolm stdenv.cc.cc.lib) ++ [
     # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
     # see https://github.com/mautrix/signal/issues/401
@@ -32,7 +34,7 @@ mkMautrixBridge (finalAttrs: {
   };
 
   doCheck = true;
-  
+
   preCheck = ''
     # Needed by the tests to be able to find libstdc++
     export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
