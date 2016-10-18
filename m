From: "Periklis Tsirakidis" <periklis.tsirakidis@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php: fix pr review comments
Date: Tue, 18 Oct 2016 16:03:01 +0000
Message-ID: <19655.patch.61ce4045985d@nixpkgs.nixlore.dev>
In-Reply-To: <19655@nixpkgs.nixlore.dev>
References: <19655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19655/commits/61ce4045985d678977182b2b331d8bcb781c52e8
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index c4493fa380da..96c85704f5ef 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -20,7 +20,7 @@ let
       enableParallelBuilding = true;
 
       buildInputs = [ flex bison pkgconfig ]
-      ++ lib.optional stdenv.isLinux [systemd ];
+        ++ lib.optional stdenv.isLinux systemd;
 
       configureFlags = [
         "EXTENSION_DIR=$(out)/lib/php/extensions"
