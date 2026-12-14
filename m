From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnxml: set __structuredAttrs, strictDeps
Date: Mon, 14 Dec 2026 23:02:23 +0000
Message-ID: <602543.patch.338bccb2f514@nixpkgs.nixlore.dev>
In-Reply-To: <602543@nixpkgs.nixlore.dev>
References: <602543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602543/commits/338bccb2f5149006a2eaa8defa052f9c5974b864
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnxml/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libnxml/package.nix b/pkgs/by-name/li/libnxml/package.nix
index 1983e4e74946..efc7f9782d72 100644
--- a/pkgs/by-name/li/libnxml/package.nix
+++ b/pkgs/by-name/li/libnxml/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libnxml";
   version = "0.18.6";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "bakulf";
     repo = "libnxml";
