From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-collector-builder: 0.166.0 -> 0.167.0
Date: Sat, 19 Dec 2026 16:53:47 +0000
Message-ID: <604727.patch.7ca5e6caac46@nixpkgs.nixlore.dev>
In-Reply-To: <604727@nixpkgs.nixlore.dev>
References: <604727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604727/commits/7ca5e6caac46813616dff3df8b22b86480086ddd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/opentelemetry-collector/builder.nix  |  6 +++---
 .../misc/opentelemetry-collector/releases.nix | 20 +++++++++----------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/builder.nix b/pkgs/tools/misc/opentelemetry-collector/builder.nix
index ee76a41833aa..1a2cb6a78a08 100644
--- a/pkgs/tools/misc/opentelemetry-collector/builder.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/builder.nix
@@ -7,17 +7,17 @@ buildGoModule rec {
   pname = "ocb";
   # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
   # whenever this version changes.
-  version = "0.166.0";
+  version = "0.167.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-collector";
     rev = "cmd/builder/v${version}";
-    hash = "sha256-IKzDu8ZR1ss2ltTH6P02UQJoIwLSK15+LF6sTdoMHkY=";
+    hash = "sha256-n3sMRL0CCd3TkTaFZ1R5rjyOpAtF8ib9kC6dY0DvboE=";
   };
 
   sourceRoot = "${src.name}/cmd/builder";
-  vendorHash = "sha256-xPv0tM6WexmF/+JqPPlWBOJRhRxo0nE21xv/S4OZlm0=";
+  vendorHash = "sha256-nITlWZtI1dq+TSMhGQB2WFt3HXb6SVunwDLGbuXxQgY=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index 1b197364b524..44a059f4da74 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -16,14 +16,14 @@ let
   builder = "${opentelemetry-collector-builder}/bin/ocb";
 
   # Keep the version in sync with the builder.
-  version = "0.166.0";
+  version = "0.167.0";
 
   # This is a weird meta-repo where all the open-telemetry collectors are.
   releasesSrc = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-collector-releases";
     rev = "v${version}";
-    hash = "sha256-A7RvwIWdwtCKiC4ZsDSd2eRj6JIHYmYaquGBe6fA10U=";
+    hash = "sha256-VdkbFiMzzG/WnqJAV6yOUxnhUDFrqY4TTI5vmzfHBL8=";
   };
 
   # Then from this src, we use the tool to generate some go code, including
@@ -170,26 +170,26 @@ in
 lib.recurseIntoAttrs {
   otelcol = mkDistribution {
     name = "otelcol";
-    sourceHash = "sha256-R7vDNi3nZc8WJmZecZio0Qq32SX5WdLHmPGKBe/20Do=";
-    vendorHash = "sha256-fH1cJ0gmtW+WUSlsvHF2MibnTjATyrb1tzcUumi5fmc=";
+    sourceHash = "sha256-dYVqZFuKnxFgKpV91/aByQ1zpM4ttYOpJ1foddn/LrA=";
+    vendorHash = "sha256-l1U5/0dkwJ0QAvglhYz+zsifwuGcwvoj/7Fd8ZDTIHo=";
   };
 
   otelcol-contrib = mkDistribution {
     name = "otelcol-contrib";
-    sourceHash = "sha256-iEWDpo892vt7YJUBeCgUlUtcC1Y20LyHaeZSo+3v56Q=";
-    vendorHash = "sha256-4i6U2McP9rd2y377TQ1XFu7wQ7lRJT2hspL7PFTv5xQ=";
+    sourceHash = "sha256-b06Lm6UP4Lj35pjUI5PZZakQUByFp6ooQ7MtJbc8CrQ=";
+    vendorHash = "sha256-aHb0Zfr9eF4HY5y5XDcok9ryz5X3oZBwQrtBqDgmEOA=";
     proxyVendor = true; # hash mismatch between linux and darwin
   };
 
   otelcol-k8s = mkDistribution {
     name = "otelcol-k8s";
-    sourceHash = "sha256-SvOxRld7rET1IDs8gogu/psYZ0mPeJfcD7J/OTHxWdw=";
-    vendorHash = "sha256-oj52E2qAqK2A2rQzNEZLAPUlpwhaMcKnvSdOP76QQnc=";
+    sourceHash = "sha256-GsH4NmVvNtPudvFjezKJp7bGCr7wQLQHNwEh/bqTFWw=";
+    vendorHash = "sha256-4nFy9EBbFzGvpzOIshr/zWE5YZPdMJI/GwbD7Lh5cwk=";
   };
 
   otelcol-otlp = mkDistribution {
     name = "otelcol-otlp";
-    sourceHash = "sha256-aoewNJdcYWfOaeS2us7xUnHM4kQw2w7nbnRYbBWHCQ0=";
-    vendorHash = "sha256-+XvVXgnCyX1Kj6kVaIZboEQibU5195li3hlHjR9EK8o=";
+    sourceHash = "sha256-zbi1JxkNso9rJTAcoaRcmMJ0y8B7jz26EDS73TmQVeE=";
+    vendorHash = "sha256-NFKFpk/rDeM82IDjPkdb7TM1omV1jS8sK567UmdCx7Y=";
   };
 }
