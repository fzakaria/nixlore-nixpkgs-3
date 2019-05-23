From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/80] pkgs/build-support: enable musl
Date: Thu, 23 May 2019 20:54:59 +0000
Message-ID: <61972.patch.df91bb06681c@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/df91bb06681c949405b10e8a17b19b1cf01db9fc
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/libredirect/default.nix   | 2 +-
 pkgs/build-support/libredirect/libredirect.c | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index d13cdd681a21..f3c4730df34a 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation {
 
   buildPhase =
     ''
-      gcc -Wall -std=c99 -O3 -shared libredirect.c -o libredirect.so -fPIC -ldl
+      ${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc -Wall -std=c99 -O3 -shared libredirect.c -o libredirect.so -fPIC -ldl
     '';
 
   installPhase = "mkdir -p $out/lib; cp libredirect.so $out/lib";
diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
index d1e8f77fb1f6..221da2382e40 100644
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -16,6 +16,9 @@ static int nrRedirects = 0;
 static char * from[MAX_REDIRECTS];
 static char * to[MAX_REDIRECTS];
 
+#undef open64 // Needed for musl
+#undef fopen64 // Needed for musl
+
 // FIXME: might run too late.
 static void init() __attribute__((constructor));
 
