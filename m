From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] python3Packages.sendspin: patch to support aiosendspin 12+
Date: Wed, 23 Dec 2026 16:08:21 +0000
Message-ID: <606534.patch.71826bf547e3@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/71826bf547e393af8efd9a56a9a8be177061f377
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sendspin/default.nix       | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/python-modules/sendspin/default.nix b/pkgs/development/python-modules/sendspin/default.nix
index ba1030a90d4f..365056c5b90e 100644
--- a/pkgs/development/python-modules/sendspin/default.nix
+++ b/pkgs/development/python-modules/sendspin/default.nix
@@ -5,6 +5,7 @@
   av,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   numpy,
   pulsectl-asyncio,
   pychromecast,
@@ -31,6 +32,27 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-cEISCLSmu5IgvlJ6Dsuc2rk04OL5+Ic0pErApnoT93c=";
   };
 
+  patches = [
+    # Support for aiosendspin 12.0.0+
+    # Backport https://github.com/Sendspin/sendspin-python-cli/pull/342
+    (fetchpatch {
+      url = "https://github.com/Sendspin/sendspin-python-cli/commit/7abd629a35b5f147164e7585ed0f5846638cbce9.patch";
+      # limited set of files to apply cleanly
+      includes = [
+        "pyproject.toml"
+        "sendspin/serve/server.py"
+        "sendspin/tui/*.py"
+        "tests/serve/test_server.py"
+      ];
+      hash = "sha256-+vNAKjKYXfXvLwFB1rqsGEo0EmrZAqFwO48jPOgUJLQ=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/tui/test_metadata_clear.py \
+      --replace-fail SessionUpdateMetadata MetadataStatePayload
+  '';
+
   pythonRelaxDeps = [ "aiosendspin" ];
 
   nativeBuildInputs = [
