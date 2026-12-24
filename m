From: "DOCtorActoAntohich" <doctoractoantohich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno: linux-compatible bin directory on macos
Date: Thu, 24 Dec 2026 10:14:37 +0000
Message-ID: <606839.patch.09f5fc098ddb@nixpkgs.nixlore.dev>
In-Reply-To: <606839@nixpkgs.nixlore.dev>
References: <606839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606839/commits/09f5fc098ddb8a75a435265fe3b9a0ed3292829b
X-GitHub-Login: DOCtorActoAntohich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index fe5678178c0d..4aff14d04026 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -157,6 +157,9 @@ buildNpmPackage rec {
           mkdir -p $out/Applications
 
           cp -R packages/bruno-electron/out/**/Bruno.app $out/Applications/
+
+          makeWrapper $out/Applications/Bruno.app/Contents/MacOS/Bruno \
+            $out/bin/bruno
         ''
       else
         ''
