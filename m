From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] python3Packages.radios_0: init at 0.3.2
Date: Wed, 23 Dec 2026 16:08:17 +0000
Message-ID: <606534.patch.f78a3a7f437f@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/f78a3a7f437f9b4147a63fc77a32413b39c8872d
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160817.qVDqRffarpUgmazIAQ5KAFVdRcoeoiJwBgFHJlTYe5Q@z>

music-assistant required package/version
---
 pkgs/development/python-modules/radios/0.nix | 77 ++++++++++++++++++++
 pkgs/top-level/python-packages.nix           |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/radios/0.nix

diff --git a/pkgs/development/python-modules/radios/0.nix b/pkgs/development/python-modules/radios/0.nix
new file mode 100644
index 000000000000..a32a4c2f202b
--- /dev/null
+++ b/pkgs/development/python-modules/radios/0.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  aiodns,
+  aiohttp,
+  awesomeversion,
+  backoff,
+  cachetools,
+  mashumaro,
+  orjson,
+  pycountry,
+  yarl,
+  aioresponses,
+  aresponses,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "radios";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "frenck";
+    repo = "python-radios";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GXiLwwjZ/pN3HquzLLWq/2EfhmrJyCXq0sovIGRB3uQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+  '';
+
+  pythonRelaxDeps = [ "pycountry" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiodns
+    aiohttp
+    awesomeversion
+    backoff
+    cachetools
+    mashumaro
+    orjson
+    pycountry
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pycountry
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    syrupy
+    aresponses
+  ];
+
+  pythonImportsCheck = [ "radios" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    changelog = "https://github.com/frenck/python-radios/releases/tag/v${finalAttrs.version}";
+    description = "Asynchronous Python client for the Radio Browser API";
+    homepage = "https://github.com/frenck/python-radios";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8ac889c1189..3415f2132354 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18270,6 +18270,8 @@ self: super: with self; {
 
   radios = callPackage ../development/python-modules/radios { };
 
+  radios_0 = callPackage ../development/python-modules/radios/0.nix { };
+
   radiotherm = callPackage ../development/python-modules/radiotherm { };
 
   radish-bdd = callPackage ../development/python-modules/radish-bdd { };
