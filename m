From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] palemoon: remove fix for upstream issue #826
Date: Sat, 13 Jan 2018 11:27:26 +0000
Message-ID: <33829.patch.c660ed4bafde@nixpkgs.nixlore.dev>
In-Reply-To: <33829@nixpkgs.nixlore.dev>
References: <33829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33829/commits/c660ed4bafde4e58473004ee655ebe2b4e404744
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/palemoon/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index 9187e7d002a5..553fd71f1468 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -76,7 +76,6 @@ stdenv.mkDerivation rec {
 
   patchPhase = ''
     chmod u+w .
-    sed -i /status4evar/d browser/installer/package-manifest.in
   '';
 
   buildPhase = ''
