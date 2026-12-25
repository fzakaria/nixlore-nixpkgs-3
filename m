From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luculent: set __structuredAttrs, strictDeps
Date: Fri, 25 Dec 2026 23:30:00 +0000
Message-ID: <607438.patch.f7ebb435ffd9@nixpkgs.nixlore.dev>
In-Reply-To: <607438@nixpkgs.nixlore.dev>
References: <607438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607438/commits/f7ebb435ffd9ff1fd974eb43b2a4e2e798998514
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luculent/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lu/luculent/package.nix b/pkgs/by-name/lu/luculent/package.nix
index 5e1c2ced6b25..5416085dced2 100644
--- a/pkgs/by-name/lu/luculent/package.nix
+++ b/pkgs/by-name/lu/luculent/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation {
   pname = "luculent";
   version = "2.0.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "http://www.eastfarthing.com/luculent/luculent.tar.xz";
     hash = "sha256-6NxLnTBnvHmTUTFa2wW0AuKPEbCqzaWQyiFVnF0sBqU=";
