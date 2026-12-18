From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inventree: skip test_backup_command_e2e
Date: Fri, 18 Dec 2026 03:23:33 +0000
Message-ID: <604044.patch.f87e719781fc@nixpkgs.nixlore.dev>
In-Reply-To: <604044@nixpkgs.nixlore.dev>
References: <604044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604044/commits/f87e719781fc6258de88f2eff6231216e6abea73
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inventree/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index 8db28a9a3937..8aae928c55a8 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -232,6 +232,10 @@ python3Packages.buildPythonApplication rec {
         "test_api_circular_unit"
         # SCIM conformance checks added in scim2-tester 0.6 fail (upstream pins 0.5.2)
         "test_suite"
+        # django-dbbackup >= 5.4.3 restores sqlite backups through the backup API,
+        # which refuses a connection with an open transaction, and the test runs
+        # inside the TestCase atomic block
+        "test_backup_command_e2e"
       ];
       skippedFuncScripts = map (funcName: ''
         grep -rlZ ${funcName} . | while IFS= read -r -d "" file; do
