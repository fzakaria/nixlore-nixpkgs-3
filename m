From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.ha-mcp: fix tests with pytest 9.2
Date: Fri, 01 Jan 2027 23:23:35 +0000
Message-ID: <610352.patch.2557a39829d3@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/2557a39829d3b4265b4e431b473c3d2b716d695d
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin the test runner to pytest 9.1 because pytest 9.2 monkeypatch changes break _CommandSurface teardown.

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/ha-mcp/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index f26d61d49a85..9a7373e62ecc 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -34,7 +34,7 @@
   pytest-asyncio,
   pytest-timeout,
   pytest-xdist,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   python-dotenv,
   python-multipart,
   pyyaml,
@@ -134,7 +134,9 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-timeout
     pytest-xdist
-    pytestCheckHook
+    # pytest 9.2's __dict__ lookup breaks _CommandSurface monkeypatch teardown:
+    # https://github.com/pytest-dev/pytest/pull/14969
+    pytest9_1CheckHook
     quickjs
     ruamel-yaml
     testcontainers
