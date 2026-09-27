From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pypac: init at 0.19.0
Date: Sun, 27 Sep 2026 18:36:02 +0000
Message-ID: <567590.patch.3de1f93ab4a7@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590/commits/3de1f93ab4a77b29e933f8f463c37d84b7241e4c
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927183602.wEqMqzYTqmH15DbK3ZyVec7HlcsQQjtD9626f7jpr50@z>

---
 .../python-modules/pypac/default.nix          | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypac/default.nix

diff --git a/pkgs/development/python-modules/pypac/default.nix b/pkgs/development/python-modules/pypac/default.nix
new file mode 100644
index 000000000000..1ae782b564c2
--- /dev/null
+++ b/pkgs/development/python-modules/pypac/default.nix
@@ -0,0 +1,62 @@
+{
+  buildPythonPackage,
+  dukpy,
+  fetchFromGitHub,
+  lib,
+  pyobjc-framework-SystemConfiguration,
+  publicsuffixlist,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  stdenv,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pypac";
+  version = "0.19.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "carsonyl";
+    repo = "pypac";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GOqLeZgyvXXXbz9raLhhmgFfmd4zDPvA/R8kG2lBp9Y=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    dukpy
+    publicsuffixlist
+    requests
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ pyobjc-framework-SystemConfiguration ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # Require DNS lookups.
+    "test_isResolvable"
+    "test_isInNet"
+    "test_dnsResolve"
+    "test_dnsResolveEx"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Requires a resolvable local hostname.
+    "test_myIpAddress"
+  ];
+
+  pythonImportsCheck = [ "pypac" ];
+
+  meta = {
+    description = "Proxy auto-config and auto-discovery for Python";
+    homepage = "https://github.com/carsonyl/pypac";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ attila ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 353a4b5d299e..334d9b1bb3e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16248,6 +16248,8 @@ self: super: with self; {
 
   pyoxipng = callPackage ../development/python-modules/pyoxipng { };
 
+  pypac = callPackage ../development/python-modules/pypac { };
+
   pypager = callPackage ../development/python-modules/pypager { };
 
   pypalazzetti = callPackage ../development/python-modules/pypalazzetti { };
