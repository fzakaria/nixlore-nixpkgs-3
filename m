From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rfc-bibtex: removed
Date: Sun, 27 Dec 2026 13:45:34 +0000
Message-ID: <608054.patch.daaa7d4cd9a5@nixpkgs.nixlore.dev>
In-Reply-To: <608054@nixpkgs.nixlore.dev>
References: <608054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608054/commits/daaa7d4cd9a5019d1a0367cfdec116d39322fa10
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't build. No release in 7 years and pretty confidential project I
dont use. I doubt anyone will miss it, if they do please fork the
project or keep it to your own overlay.
---
 pkgs/by-name/rf/rfc-bibtex/package.nix | 37 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/rf/rfc-bibtex/package.nix

diff --git a/pkgs/by-name/rf/rfc-bibtex/package.nix b/pkgs/by-name/rf/rfc-bibtex/package.nix
deleted file mode 100644
index fdd8f1bff78d..000000000000
--- a/pkgs/by-name/rf/rfc-bibtex/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "rfc-bibtex";
-  version = "0.3.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "iluxonchik";
-    repo = "rfc-bibtex";
-    tag = finalAttrs.version;
-    hash = "sha256-bPCNQqiG50vWVFA6J2kyxftwsXunHTNBdSkoIRYkb0s=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-    vcrpy
-  ];
-
-  pythonImportsCheck = [
-    "rfc_bibtex"
-  ];
-
-  meta = {
-    homepage = "https://github.com/iluxonchik/rfc-bibtex/";
-    description = "Generate Bibtex entries for IETF RFCs and Internet-Drafts";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ teto ];
-    mainProgram = "rfcbibtex";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 234a8e6f0fe7..5cc784c297ca 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2531,6 +2531,7 @@ mapAliases {
   retroarchFull = throw "'retroarchFull' has been renamed to/replaced by 'retroarch-full'"; # Converted to throw 2025-10-27
   retroshare06 = throw "'retroshare06' has been renamed to/replaced by 'retroshare'"; # Converted to throw 2025-10-27
   rewind-ai = throw "'rewind-ai' has been removed due to lack of maintenance upstream"; # Added 2025-08-03
+  rfc-bibtex = throw "'rfc-bibtex' has been removed due to lack of maintenance upstream"; # Added 2026-12-27
   rHttp = rhttp; # Added 2026-07-05
   rigsofrods = throw "'rigsofrods' has been renamed to/replaced by 'rigsofrods-bin'"; # Converted to throw 2025-10-27
   rili = throw "'rili' has been dropped in favor of its maintained fork 'li-ri'"; # Added 2026-01-03
