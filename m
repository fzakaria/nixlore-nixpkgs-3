From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] doc/javascript: use nodejs-slim in pnpm override
Date: Sun, 14 Jun 2026 13:38:24 +0000
Message-ID: <531657.patch.a4045e836baa@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657/commits/a4045e836baa237d5336b39b08184aad1b8a8a8d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm recently switched to using nodejs-slim. This was not reflected in
the documentation, as it still contained an example overriding nodejs,
instead of nodejs-slim.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 doc/languages-frameworks/javascript.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index eb4e5587a3b1..a98575df9fd5 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -310,7 +310,7 @@ let
   # The latest major version is always available under `pkgs.pnpm`
   # Optionally override pnpm to use a custom nodejs version
   # Make sure that the same nodejs version is referenced in nativeBuildInputs
-  # pnpm = pnpm_11.override { nodejs = nodejs_24; };
+  # pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
   pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
