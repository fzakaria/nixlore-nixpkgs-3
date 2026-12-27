From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lightum: set __structuredAttrs, strictDeps
Date: Sun, 27 Dec 2026 23:06:56 +0000
Message-ID: <608263.patch.e047e6d91d35@nixpkgs.nixlore.dev>
In-Reply-To: <608263@nixpkgs.nixlore.dev>
References: <608263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608263/commits/e047e6d91d3559856b69e7e9856daae21c40c7ea
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightum/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lightum/package.nix b/pkgs/by-name/li/lightum/package.nix
index baf58bfde4f9..2910f8e188ad 100644
--- a/pkgs/by-name/li/lightum/package.nix
+++ b/pkgs/by-name/li/lightum/package.nix
@@ -15,11 +15,14 @@ stdenv.mkDerivation {
   pname = "lightum";
   version = "2.3.1-unstable-2014-06-07";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "poliva";
     repo = "lightum";
     rev = "123e6babe0669b23d4c1dfa5511088608ff2baa8";
-    sha256 = "sha256-dzWUVY2srgk6BM6jZ7FF+snxnPopz3fx9nq+mVkmogc=";
+    hash = "sha256-dzWUVY2srgk6BM6jZ7FF+snxnPopz3fx9nq+mVkmogc=";
   };
 
   nativeBuildInputs = [ pkg-config ];
