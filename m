From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-alertmanager: add option to configure ALERT_LINKS
Date: Fri, 18 Dec 2026 01:47:27 +0000
Message-ID: <604026.patch.9428bb9d48ff@nixpkgs.nixlore.dev>
In-Reply-To: <604026@nixpkgs.nixlore.dev>
References: <604026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604026/commits/9428bb9d48ff5cd18f94e5f066753b0ab2817f0a
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/matrix/matrix-alertmanager.nix   | 40 +++++++++++++++++++
 nixos/tests/matrix/matrix-alertmanager.nix    | 21 ++++++++++
 2 files changed, 61 insertions(+)

diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
index f01ba3d9d8c3..1a299a86c001 100644
--- a/nixos/modules/services/matrix/matrix-alertmanager.nix
+++ b/nixos/modules/services/matrix/matrix-alertmanager.nix
@@ -77,6 +77,41 @@ in
       default = false;
       description = "Makes the bot mention @room when posting an alert";
     };
+    alertLinks = lib.mkOption {
+      type = lib.types.listOf (
+        lib.types.submodule {
+          options = {
+            name = lib.mkOption {
+              type = lib.types.strMatching "[^:|]+";
+              description = "Text of the link. Must not contain `:` or `|`.";
+            };
+            url = lib.mkOption {
+              type = lib.types.strMatching "[^|]+";
+              description = "URL template of the link. Must not contain `|`.";
+            };
+          };
+        }
+      );
+      default = [ ];
+      description = ''
+        Custom links to add to each alert, in the order given. If not set, a
+        single "Alert link" pointing to the alert's generator URL is added.
+
+        URL templates can contain the placeholders `{generatorURL}`,
+        `{labels.<name>}` and `{annotations.<name>}`. A link whose URL is just
+        `{annotations.<name>}` is skipped for alerts that don't have that annotation.
+      '';
+      example = [
+        {
+          name = "Grafana";
+          url = "{annotations.grafana}";
+        }
+        {
+          name = "Silence";
+          url = "https://alertmanager.example.com/#/silences/new?filter={labels.alertname}";
+        }
+      ];
+    };
     tokenFile = lib.mkOption {
       type = lib.types.externalPath;
       description = "File that contains a valid Matrix token for the Matrix user.";
@@ -120,6 +155,11 @@ in
         MATRIX_USER = cfg.matrixUser;
         MENTION_ROOM = if cfg.mention then "1" else "0";
         NODE_ENV = "production";
+        ALERT_LINKS = lib.mkIf (cfg.alertLinks != [ ]) (
+          lib.concatMapStringsSep "|" (
+            link: "${link.name}:${lib.replaceStrings [ "%" ] [ "%%" ] link.url}"
+          ) cfg.alertLinks
+        );
       };
 
       script = ''
diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
index ced09dce7ad4..3ced7c8bcf1c 100644
--- a/nixos/tests/matrix/matrix-alertmanager.nix
+++ b/nixos/tests/matrix/matrix-alertmanager.nix
@@ -109,6 +109,17 @@ in
             }
           ];
           matrixUser = "alertmanager";
+          alertLinks = [
+            {
+              name = "Silence";
+              url = "https://alertmanager.example.com/#/silences/new?filter={labels.alertname}&test=42%2042";
+            }
+            {
+              name = "Grafana";
+              url = "{annotations.grafana}";
+            }
+          ];
+
         };
       };
   };
@@ -139,5 +150,15 @@ in
           f""" -d '{{"receiver": "{receiver}", "alerts": []}}' """
           "'http://localhost:3000/alerts?secret=fakesecret'"
         )
+
+    with subtest("make sure alert links are ordered and escaped correctly"):
+      expected = (
+        "ALERT_LINKS="
+        "Silence:https://alertmanager.example.com/#/silences/new?filter={labels.alertname}&test=42%2042"
+        "|Grafana:{annotations.grafana}"
+      )
+      matrix_alertmanager.succeed(
+        f"grep -zqFx '{expected}' /proc/$(pgrep -o -u matrix-alertmanager)/environ"
+     )
   '';
 }
