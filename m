From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libowlevelzs: set __structuredAttrs, strictDeps
Date: Mon, 14 Dec 2026 22:57:27 +0000
Message-ID: <602540.patch.4fc406c676a7@nixpkgs.nixlore.dev>
In-Reply-To: <602540@nixpkgs.nixlore.dev>
References: <602540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602540/commits/4fc406c676a79fdecbb9eb9636fa72240326be4f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libowlevelzs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libowlevelzs/package.nix b/pkgs/by-name/li/libowlevelzs/package.nix
index 477a2429a69b..2be2d8e1589b 100644
--- a/pkgs/by-name/li/libowlevelzs/package.nix
+++ b/pkgs/by-name/li/libowlevelzs/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libowlevelzs";
   version = "0.1.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "fogti";
     repo = "libowlevelzs";
