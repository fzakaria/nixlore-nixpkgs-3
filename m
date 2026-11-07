From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.docling-core: relax doclang version constraint
Date: Sat, 07 Nov 2026 13:14:15 +0000
Message-ID: <584476.patch.0c1eaf5a3363@nixpkgs.nixlore.dev>
In-Reply-To: <584476@nixpkgs.nixlore.dev>
References: <584476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584476/commits/0c1eaf5a33638206e8484a97d8b67ebbf0bf05a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream 2.110.0 still caps doclang at <0.12.

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/docling-core/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index 5c8ee5760703..25de8b2063d8 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -53,6 +53,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "defusedxml"
+    # Upstream has not declared compatibility with doclang 0.12 yet:
+    # https://github.com/docling-project/docling-core/blob/v2.110.0/pyproject.toml#L55
+    "doclang"
     "pillow"
     "pydantic-settings"
     "typer"
