From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] verbose testing to help track darwin failure
Date: Mon, 16 Jul 2018 01:39:26 +0000
Message-ID: <43594.patch.698f639690e2@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594/commits/698f639690e2297e0113bd7a1965e9a1d987bfc1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cryptominisat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index b066d41e7413..fdd4598df7ad 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ boost libzip sqlite python ncurses];
   nativeBuildInputs = [ cmake lit ];
 
-  cmakeFlags = [ "-DENABLE_TESTING=ON" ];
+  cmakeFlags = [ "-DENABLE_TESTING=ON" "-DLIT_ARGS=-vv" ];
 
   hardeningDisable = [ "fortify" ];
 
