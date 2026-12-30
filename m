From: "Robert Schaffar-Taurok" <robert@projektbuero.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm-lockfile-fix: 0.1.1 -> 0.1.3
Date: Wed, 30 Dec 2026 17:38:37 +0000
Message-ID: <609511.patch.0d8dccfebe24@nixpkgs.nixlore.dev>
In-Reply-To: <609511@nixpkgs.nixlore.dev>
References: <609511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609511/commits/0d8dccfebe2488077139438efe9450d34e4dd38d
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jeslie0/npm-lockfile-fix/blob/v0.1.3/CHANGELOG.md
Assisted-by: Pi, OpenAI GPT-6.3 Astra
---
 pkgs/by-name/np/npm-lockfile-fix/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/np/npm-lockfile-fix/package.nix b/pkgs/by-name/np/npm-lockfile-fix/package.nix
index eecb5e6aa87b..493fbd1eb28a 100644
--- a/pkgs/by-name/np/npm-lockfile-fix/package.nix
+++ b/pkgs/by-name/np/npm-lockfile-fix/package.nix
@@ -9,22 +9,16 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "npm-lockfile-fix";
-  version = "0.1.1";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeslie0";
     repo = "npm-lockfile-fix";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-P93OowrVkkOfX5XKsRsg0c4dZLVn2ZOonJazPmHdD7g=";
+    hash = "sha256-Mfp35dNfG59qMYN1b4cfQHdd4zQXIgmWgD9kBT02iZE=";
   };
 
-  # The v0.1.1 tag still declares 0.1.0 in setup.py.
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'version="0.1.0"' 'version="${finalAttrs.version}"'
-  '';
-
   build-system = with python3.pkgs; [
     setuptools
   ];
