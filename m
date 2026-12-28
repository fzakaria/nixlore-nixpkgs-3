From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.oelint-parser: relax deprecated
Date: Mon, 28 Dec 2026 10:59:52 +0000
Message-ID: <608416.patch.6c943332f00a@nixpkgs.nixlore.dev>
In-Reply-To: <608416@nixpkgs.nixlore.dev>
References: <608416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608416/commits/6c943332f00ac83ca9fb5cb2cf8b770b06c6eac0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pins Deprecated ~= 1.2, but nixpkgs now has deprecated 3.0.1
and the runtime dependency check fails. oelint-parser declares the
dependency but does not import it.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 5d984d1f546a075cf58762d87254bd8317f8d126)
---
 pkgs/development/python-modules/oelint-parser/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
index b3faccd6e05c..b2b862150d2c 100644
--- a/pkgs/development/python-modules/oelint-parser/default.nix
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -23,7 +23,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-J3c4JNCEeHCwgPddbGUl+LFI0CU3YQd5esqfYCp6dEw=";
   };
 
-  pythonRelaxDeps = [ "regex" ];
+  pythonRelaxDeps = [
+    "deprecated"
+    "regex"
+  ];
 
   build-system = [ setuptools ];
 
