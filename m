From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mistralai-otel-observability: init at 0.6.1
Date: Fri, 25 Dec 2026 20:43:44 +0000
Message-ID: <607375.patch.ff61e618783d@nixpkgs.nixlore.dev>
In-Reply-To: <607375@nixpkgs.nixlore.dev>
References: <607375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607375/commits/ff61e618783da30d5103cfb980bd1781805cedb6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mistralai-otel-observability/default.nix  | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/mistralai-otel-observability/default.nix

diff --git a/pkgs/development/python-modules/mistralai-otel-observability/default.nix b/pkgs/development/python-modules/mistralai-otel-observability/default.nix
new file mode 100644
index 000000000000..4213c28ae795
--- /dev/null
+++ b/pkgs/development/python-modules/mistralai-otel-observability/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  opentelemetry-api,
+  opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-sdk,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mistralai-otel-observability";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "mistralai_otel_observability";
+    inherit (finalAttrs) version;
+    hash = "sha256-Gz5QfgesbSyJOobzRTynq53MZQDVwtaz0WxU8w1kUUA=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  # The sdist has no Git metadata for uv-dynamic-versioning
+  env.UV_DYNAMIC_VERSIONING_BYPASS = finalAttrs.version;
+
+  # Upstream requires 1.45.1, while nixpkgs currently provides 1.43.0
+  pythonRelaxDeps = [ "opentelemetry-api" ];
+  dependencies = [
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-sdk
+  ];
+
+  pythonImportsCheck = [ "mistralai.observability.otel" ];
+
+  doCheck = false; # No tests in the sdist
+
+  meta = {
+    description = "OTLP-first Mistral AI observability SDK";
+    homepage = "https://pypi.org/project/mistralai-otel-observability/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cf4bbc65b3..1ee97bf82cc6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11230,6 +11230,10 @@ self: super: with self; {
 
   mistralai = callPackage ../development/python-modules/mistralai { };
 
+  mistralai-otel-observability =
+    callPackage ../development/python-modules/mistralai-otel-observability
+      { };
+
   mistralai-vibe-harness = callPackage ../development/python-modules/mistralai-vibe-harness { };
 
   mistune = callPackage ../development/python-modules/mistune { };
