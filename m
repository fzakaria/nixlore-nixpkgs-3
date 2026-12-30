From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psitransfer: 2.4.6 -> 2.4.8
Date: Wed, 30 Dec 2026 21:22:50 +0000
Message-ID: <609580.patch.84dddc17da5d@nixpkgs.nixlore.dev>
In-Reply-To: <609580@nixpkgs.nixlore.dev>
References: <609580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609580/commits/84dddc17da5db973fb14c750ce64a56f9e90c433
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psitransfer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ps/psitransfer/package.nix b/pkgs/by-name/ps/psitransfer/package.nix
index 41f7648970f5..84c652eb0e7b 100644
--- a/pkgs/by-name/ps/psitransfer/package.nix
+++ b/pkgs/by-name/ps/psitransfer/package.nix
@@ -8,22 +8,22 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "psitransfer";
-  version = "2.4.6";
+  version = "2.4.8";
 
   src = fetchFromGitHub {
     owner = "psi-4ward";
     repo = "psitransfer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ezrDzMWKIP7SXHgSifwtGNjvaHAX6Yfk95vYjleT8+w=";
+    hash = "sha256-UR0vOYSjf9IwpfCysi7DtIF3eNyhQ7y4eJk1TVdPS4M=";
   };
 
-  npmDepsHash = "sha256-kxco70h2Gy3ldjUY93d6i7XpmJXulgjfmbt2lYhmvSo=";
+  npmDepsHash = "sha256-WXlJEzklgnOE4J5SXRJaTzDw2kBcswUM3CXqBZmlXUU=";
 
   app = buildNpmPackage {
     pname = "psitransfer-app";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-vbb7GGWiYt5ZqqFuEpJTO55oNJ+G5Lu0mXJQM1l7c/E=";
+    npmDepsHash = "sha256-PPP+Zdgshe5uRJQ2OaIzluOfhgoMV1P+uPrTSmU+cic=";
 
     postPatch = ''
       # https://github.com/psi-4ward/psitransfer/pull/284
