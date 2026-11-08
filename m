From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.opentelemetry-instrumentation-urllib3: add missing test dependency
Date: Sun, 08 Nov 2026 22:59:56 +0000
Message-ID: <585167.patch.c48e1f9bd68b@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/c48e1f9bd68b2c71178c4d62a1cbda7320a1c628
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-urllib3/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
index 9bccc9526e6f..7d7f8c19efea 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
@@ -17,6 +17,7 @@
   # tests
   httpretty,
   mocket,
+  pytest-benchmark,
   opentelemetry-test-utils,
   pytestCheckHook,
   respx,
@@ -51,6 +52,7 @@ buildPythonPackage {
     httpretty
     mocket
     opentelemetry-test-utils
+    pytest-benchmark
     pytestCheckHook
     respx
     urllib3
