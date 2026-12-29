From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.open-webui: test opentelemetry as well
Date: Tue, 29 Dec 2026 14:32:58 +0000
Message-ID: <608950.patch.3d02b7e00b13@nixpkgs.nixlore.dev>
In-Reply-To: <608950@nixpkgs.nixlore.dev>
References: <608950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608950/commits/3d02b7e00b131895415865123a521050b9235936
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/open-webui.nix | 51 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/nixos/tests/open-webui.nix b/nixos/tests/open-webui.nix
index 30af530c9f24..6331a96e5692 100644
--- a/nixos/tests/open-webui.nix
+++ b/nixos/tests/open-webui.nix
@@ -7,6 +7,8 @@
 let
   mainPort = "8080";
   webuiName = "NixOS Test";
+  otlpEndpoint = "127.0.0.1:4317";
+  otelServiceName = "open-webui-nixos-test";
 in
 {
   name = "open-webui";
@@ -28,6 +30,15 @@ in
           environment = {
             # Requires network connection
             RAG_EMBEDDING_MODEL = "";
+
+            ENABLE_OTEL = "True";
+            ENABLE_OTEL_TRACES = "True";
+            ENABLE_OTEL_METRICS = "True";
+            ENABLE_OTEL_LOGS = "True";
+            OTEL_EXPORTER_OTLP_ENDPOINT = "http://${otlpEndpoint}";
+            OTEL_EXPORTER_OTLP_INSECURE = "True";
+            OTEL_METRICS_EXPORT_INTERVAL_MILLIS = "1000";
+            OTEL_SERVICE_NAME = otelServiceName;
           };
 
           # Test that environment variables can be
@@ -36,6 +47,26 @@ in
             WEBUI_NAME="${webuiName}"
           '';
         };
+
+        # Prints all the telemetry it receives to the journal.
+        services.opentelemetry-collector = {
+          enable = true;
+          settings = {
+            receivers.otlp.protocols.grpc.endpoint = otlpEndpoint;
+            exporters.debug.verbosity = "detailed";
+            service.pipelines =
+              lib.genAttrs
+                [
+                  "traces"
+                  "metrics"
+                  "logs"
+                ]
+                (_: {
+                  receivers = [ "otlp" ];
+                  exporters = [ "debug" ];
+                });
+          };
+        };
       };
   };
 
@@ -45,6 +76,7 @@ in
 
     machine.start()
 
+    machine.wait_for_unit("opentelemetry-collector.service")
     machine.wait_for_unit("open-webui.service")
     machine.wait_for_open_port(${mainPort})
 
@@ -69,5 +101,24 @@ in
     assert (
         webui_opensearch_url.get("template") == "http://localhost:8080/?q={searchTerms}"
     ), "opensearch url doesn't match the configured port"
+
+    def wait_for_telemetry(pattern: str) -> None:
+        machine.wait_until_succeeds(
+            f"journalctl -u opentelemetry-collector.service -o cat | grep -E -- '{pattern}'",
+            timeout=60,
+        )
+
+    with subtest("OpenTelemetry data reaches the collector"):
+        wait_for_telemetry(r"service\.name: Str\(${otelServiceName}\)")
+
+    with subtest("OpenTelemetry traces are exported"):
+        wait_for_telemetry(r"Name +: GET /api/config")
+
+    with subtest("OpenTelemetry metrics are exported"):
+        wait_for_telemetry(r"-> Name: http\.server\.requests")
+        wait_for_telemetry(r"-> Name: webui\.users\.total")
+
+    with subtest("OpenTelemetry logs are exported"):
+        wait_for_telemetry(r"LogRecord #[0-9]+")
   '';
 }
