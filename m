From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] parson: set __structuredAttrs, strictDeps
Date: Mon, 14 Dec 2026 23:15:45 +0000
Message-ID: <602550.patch.f2101202b78a@nixpkgs.nixlore.dev>
In-Reply-To: <602550@nixpkgs.nixlore.dev>
References: <602550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602550/commits/f2101202b78ac8419cc5e537cb0d4cec4d464170
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parson/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/parson/package.nix b/pkgs/by-name/pa/parson/package.nix
index 0fd421e222c2..741778ea66f1 100644
--- a/pkgs/by-name/pa/parson/package.nix
+++ b/pkgs/by-name/pa/parson/package.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "parson";
   version = "1.5.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "kgabis";
     repo = "parson";
