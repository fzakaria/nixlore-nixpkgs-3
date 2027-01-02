From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdocker: add missing installPhase hooks
Date: Sat, 02 Jan 2027 10:34:39 +0000
Message-ID: <610505.patch.ae5c1e2e1f5f@nixpkgs.nixlore.dev>
In-Reply-To: <610505@nixpkgs.nixlore.dev>
References: <610505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610505/commits/ae5c1e2e1f5f73125c80970ddd19cefb0bc5d5c2
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5521dc267ac43e3f577e041dc580c8446a6a6964
---
 pkgs/by-name/rd/rdocker/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rd/rdocker/package.nix b/pkgs/by-name/rd/rdocker/package.nix
index 3dacf276700e..bcba4a5a5349 100644
--- a/pkgs/by-name/rd/rdocker/package.nix
+++ b/pkgs/by-name/rd/rdocker/package.nix
@@ -20,7 +20,11 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 rdocker.sh $out/bin/rdocker
+
+    runHook postInstall
   '';
 
   postInstall = ''
