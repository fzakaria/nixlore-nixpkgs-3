From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libclipboard: set __structuredAttrs, strictDeps
Date: Mon, 14 Dec 2026 23:27:44 +0000
Message-ID: <602559.patch.909b0aff0d41@nixpkgs.nixlore.dev>
In-Reply-To: <602559@nixpkgs.nixlore.dev>
References: <602559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602559/commits/909b0aff0d41b44c60fcb6a17fd8a02a6ff05a69
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libclipboard/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
index b243593e65c5..90f0992da6d6 100644
--- a/pkgs/by-name/li/libclipboard/package.nix
+++ b/pkgs/by-name/li/libclipboard/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libclipboard";
   version = "1.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "jtanx";
     repo = "libclipboard";
