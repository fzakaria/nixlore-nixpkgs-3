From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.libagent: 0.16.1 -> 0.16.2
Date: Mon, 06 Jul 2026 07:37:03 +0000
Message-ID: <538899.patch.0eaf16fd72d6@nixpkgs.nixlore.dev>
In-Reply-To: <538899@nixpkgs.nixlore.dev>
References: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899/commits/0eaf16fd72d6da8758fa7d1d7c480b84d73856a0
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706073703.nKWiRKuj3IlKzPe6h73Sk2S6uGKBFeMGUOo-xwVa2bg@z>

libagent no longer depends on ecdsa, which is marked insecure
(CVE-2024-23342), so trezor-agent builds without permitting it.

onlykey-agent uses a fork of libagent that still needs ecdsa, so add it
there explicitly.

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01NeFHfhm6NVcGqr4U6Yw6iv
---
 pkgs/by-name/on/onlykey-agent/package.nix            | 5 ++++-
 pkgs/development/python-modules/libagent/default.nix | 6 ++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/on/onlykey-agent/package.nix b/pkgs/by-name/on/onlykey-agent/package.nix
index 9f7328655440..6debd97896b4 100644
--- a/pkgs/by-name/on/onlykey-agent/package.nix
+++ b/pkgs/by-name/on/onlykey-agent/package.nix
@@ -19,7 +19,10 @@ let
       hash = "sha256-bvX2zgzgeY22BYxBN5wOUX1TULEW6z01fH4cuPjCcec=";
     };
 
-    dependencies = old.dependencies ++ [ python3Packages.pycryptodome ];
+    dependencies = old.dependencies ++ [
+      python3Packages.ecdsa
+      python3Packages.pycryptodome
+    ];
 
     pythonImportsCheck = [
       "libagent"
diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
index 3da7e23c5057..55cbd0960b90 100644
--- a/pkgs/development/python-modules/libagent/default.nix
+++ b/pkgs/development/python-modules/libagent/default.nix
@@ -7,7 +7,6 @@
   setuptools,
   cryptography,
   docutils,
-  ecdsa,
   gnupg,
   pinentry-curses,
   semver,
@@ -26,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "libagent";
-  version = "0.16.1";
+  version = "0.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "romanz";
     repo = "trezor-agent";
     tag = "libagent/${finalAttrs.version}";
-    hash = "sha256-JFHBE2o5VSJaz5yeCiXmBchm4/1gA+dZ/PRt3+WENdA=";
+    hash = "sha256-zGh1/m0p9gl9aSW1KYBfq8wWQ+yNLJkSnGbC6Hwxdhs=";
   };
 
   # hardcode the path to gpgconf and pinentry in the libagent library
@@ -55,7 +54,6 @@ buildPythonPackage (finalAttrs: {
     configargparse
     python-daemon
     pymsgbox
-    ecdsa
     docutils
     mnemonic
     semver
