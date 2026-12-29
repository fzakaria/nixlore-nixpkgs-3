From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] eigen_5: enable strictDeps
Date: Tue, 29 Dec 2026 01:02:31 +0000
Message-ID: <608758.patch.2f4cea7304fc@nixpkgs.nixlore.dev>
In-Reply-To: <608758@nixpkgs.nixlore.dev>
References: <608758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608758/commits/2f4cea7304fc6d8476ccfb013d1a360feaa0a5ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen_5/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
index 3fee03d6846c..420b17cce159 100644
--- a/pkgs/by-name/ei/eigen_5/package.nix
+++ b/pkgs/by-name/ei/eigen_5/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     graphviz
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     (lib.cmakeBool "EIGEN_BUILD_DOC" withDoc)
   ];
