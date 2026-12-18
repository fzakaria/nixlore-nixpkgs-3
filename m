From: =?utf-8?q?Gr=C3=A9gory_marti?= <greg.marti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-integrations-core: allow setting the version of extra integrations
Date: Fri, 18 Dec 2026 11:44:11 +0000
Message-ID: <604177.patch.13512cb9eca6@nixpkgs.nixlore.dev>
In-Reply-To: <604177@nixpkgs.nixlore.dev>
References: <604177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604177/commits/13512cb9eca6adeafc988e876568aa4f7ffff82a
X-GitHub-Login: gmarti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../modules/services/monitoring/datadog-agent.nix |  9 +++++++++
 .../networking/dd-agent/integrations-core.nix     | 15 ++++++++++++---
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index dd943d4cf7dd..8bbb4657656e 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -153,11 +153,20 @@ in
         To include additional integrations the name of the derivation
         and a function to filter its dependencies from the Python
         package set must be provided.
+
+        Alternatively, provide an attribute set with the integration's
+        `version` and an optional `dependencies` function. Without a
+        version, the integration is built with the integrations-core
+        release version, which fails the Python metadata check when the
+        two differ.
       '';
 
       example = lib.literalExpression ''
         {
           ntp = pythonPackages: [ pythonPackages.ntplib ];
+          elastic = {
+            version = "9.0.1";
+          };
         }
       '';
     };
diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
index 99c1cf0e1d15..dcf89b5213f8 100644
--- a/pkgs/tools/networking/dd-agent/integrations-core.nix
+++ b/pkgs/tools/networking/dd-agent/integrations-core.nix
@@ -22,6 +22,10 @@
 #     # integrations-core repository) to a function that receives the
 #     # Python package set and returns the required dependencies.g
 #     ntp = (ps: [ ps.ntplib ]);
+#
+#     # Alternatively, an attribute set with the integration's own
+#     # `version` (from its `__about__.py`) and optional `dependencies`.
+#     elastic = { version = "9.0.1"; };
 #   };
 #
 # in ddAgentWithNtp = datadog-agent.overrideAttrs(_ : {
@@ -141,12 +145,17 @@ let
   # All integrations (default + extra):
   integrations = defaultIntegrations // extraIntegrations;
   builtIntegrations = mapAttrs (
-    pname: fdeps:
+    pname: integration:
+    let
+      spec = if lib.isFunction integration then { dependencies = integration; } else integration;
+    in
     buildIntegration {
       pname = "datadog-${pname}";
-      version = defaultIntegrationVersions.${pname} or version;
+      version = spec.version or defaultIntegrationVersions.${pname} or version;
       sourceRoot = pname;
-      propagatedBuildInputs = (fdeps python3Packages) ++ [ datadog_checks_base ];
+      propagatedBuildInputs = (spec.dependencies or (_: [ ])) python3Packages ++ [
+        datadog_checks_base
+      ];
     }
   ) integrations;
 
