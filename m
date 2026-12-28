From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-forked: fix with pytest 9.2
Date: Mon, 28 Dec 2026 12:38:29 +0000
Message-ID: <608455.patch.688a1bc43c59@nixpkgs.nixlore.dev>
In-Reply-To: <608455@nixpkgs.nixlore.dev>
References: <608455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608455/commits/688a1bc43c59218eb5f977578af54385861eb81b
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228123829.6govPEKtBeS0-nKCcfL6u0vdjXtAKCAn7i278pUk8X0@z>

Assisted-by: Claude Code (Opus 5.5, claude-opus-5-5)
---
 .../development/python-modules/pytest-forked/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
index b880917474f4..e48a8de3808b 100644
--- a/pkgs/development/python-modules/pytest-forked/default.nix
+++ b/pkgs/development/python-modules/pytest-forked/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   setuptools-scm,
   pytest,
@@ -21,6 +22,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-RPuJAukcfVjZHZQ+a/bxADhY3BJKmSe3S/6eHUG3kYQ=";
   };
 
+  patches = [
+    # https://github.com/pytest-dev/pytest-forked/pull/112
+    (fetchpatch {
+      url = "https://github.com/pytest-dev/pytest-forked/commit/011c39af6f9adc26ef2881d97b2df7bc77f3ab7d.patch";
+      hash = "sha256-gqGctTRRjLfivVpU4jJ4TessvHAXb6Mw58TeFLe+y24=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
