From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/discourse: tighten permission of mail-receiver service state directory
Date: Sun, 13 Dec 2026 18:09:27 +0000
Message-ID: <601956.patch.6cee712aae19@nixpkgs.nixlore.dev>
In-Reply-To: <601956@nixpkgs.nixlore.dev>
References: <601956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601956/commits/6cee712aae1988a45ffa2839ed757ab66da8cda7
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The permissions of /var/lib/discourse-mail-receiver
are very open currently.

This change also adds an additional assertion to the NixOS test to test
exposure of the discourse-rake API key creation function to prevent later
regressions; this is strictly speaking unrelated to this change
---
 nixos/modules/services/web-apps/discourse.nix |  2 ++
 nixos/tests/discourse.nix                     | 11 +++++++++++
 2 files changed, 13 insertions(+)

diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index 80fa2964b2af..4db68a6c205f 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -1095,8 +1095,10 @@ in
           RuntimeDirectory = "discourse-mail-receiver";
           RuntimeDirectoryMode = "0700";
           StateDirectory = "discourse-mail-receiver";
+          StateDirectoryMode = "0700";
           User = "discourse";
           Group = "discourse";
+          UMask = "0077";
         };
       }
     );
diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index 0869822d80a4..05d7bb96d0da 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -207,6 +207,9 @@ in
           'curl -sS -f https://${discourseDomain}/posts -X POST -H "Content-Type: application/json" -H "Api-Key: $(<api_key)" -H "Api-Username: system" -d \'${request}\' ',
       )
 
+      # Creating API keys is only possible as discourse user
+      discourse.fail("sudo -u nobody discourse-rake api_key:create_master[secondary]")
+
       client.wait_until_succeeds("reply-to-email")
 
       discourse.wait_until_succeeds(
@@ -220,5 +223,13 @@ in
         discourse.log(discourse.succeed(
             "echo 'puts UserEmail.find_by(email: \"${nodes.discourse.services.discourse.admin.email}\")&.user&.attributes; exit' | discourse-console"
         ))
+
+      with subtest("Check permisisons"):
+        def get_mode(path: str) -> str:
+          return discourse.succeed(f"stat -c '%a' {path}").strip()
+
+        t.assertEqual(get_mode("/var/lib/discourse-mail-receiver/api_key"), "600")
+        t.assertEqual(get_mode("/run/discourse-mail-receiver/mail-receiver-environment.json"), "600")
+        t.assertEqual(get_mode("/run/discourse/config"), "750")
     '';
 }
