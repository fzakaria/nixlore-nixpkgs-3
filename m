From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] q-text-as-data: skip python metadata check
Date: Mon, 28 Dec 2026 00:55:50 +0000
Message-ID: <608285.patch.8b67bb53bf8c@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/8b67bb53bf8c571a50be04b6409a476efd388c64
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we change the pname of this package to just `q`, but we
already have another package called `q`.
---
 pkgs/by-name/q-/q-text-as-data/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/q-/q-text-as-data/package.nix b/pkgs/by-name/q-/q-text-as-data/package.nix
index 93b9dd4d2af3..7b68902efd58 100644
--- a/pkgs/by-name/q-/q-text-as-data/package.nix
+++ b/pkgs/by-name/q-/q-text-as-data/package.nix
@@ -26,6 +26,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doCheck = false;
 
+  # Python project name is just "q".
+  dontCheckPythonMetadata = true;
+
   patchPhase = ''
     # remove broken symlink
     rm bin/qtextasdata.py
