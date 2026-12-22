From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atkinson-monolegible: set __structuredAttrs, strictDeps
Date: Tue, 22 Dec 2026 18:45:26 +0000
Message-ID: <606057.patch.a99fc60e0eb0@nixpkgs.nixlore.dev>
In-Reply-To: <606057@nixpkgs.nixlore.dev>
References: <606057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606057/commits/a99fc60e0eb0a2fe439b25d6d3495b37e5965a44
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atkinson-monolegible/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/at/atkinson-monolegible/package.nix b/pkgs/by-name/at/atkinson-monolegible/package.nix
index c06ecff021bb..7ec389eaa891 100644
--- a/pkgs/by-name/at/atkinson-monolegible/package.nix
+++ b/pkgs/by-name/at/atkinson-monolegible/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation {
   pname = "atkinson-monolegible";
   version = "0-unstable-2023-02-27";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Hylian";
     repo = "atkinson-monolegible";
