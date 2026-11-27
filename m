From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] sabnzbd: enable unit tests
Date: Fri, 27 Nov 2026 19:39:18 +0000
Message-ID: <594319.patch.e5c29c5f8d06@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/e5c29c5f8d067ab730bb91d813786c500beb81a1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
---
 pkgs/by-name/sa/sabnzbd/package.nix | 46 ++++++++++++++++++++++++++++-
 1 file changed, 45 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 9a9baeb67b39..3c1f7aa6ada0 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -74,7 +74,51 @@ python3Packages.buildPythonApplication rec {
     uvicorn
   ];
 
-  doCheck = false;
+  nativeCheckInputs = [
+    unrar
+    _7zz
+  ]
+  ++ (with python3Packages; [
+    flaky
+    lxml
+    # The shared test helper imports Playwright even for tests without a browser.
+    playwright
+    pyfakefs
+    pytestCheckHook
+    pytest-asyncio
+    pytest-httpserver
+    pytest-mock
+    pytest-xdist
+    werkzeug
+    xmltodict
+  ]);
+
+  disabledTestPaths = [
+    # Imports Tavern during collection.
+    "tests/test_functional_api.py"
+
+    # Require a browser via pytest-playwright's page fixture.
+    "tests/test_functional_config.py"
+    "tests/test_functional_downloads.py"
+    "tests/test_functional_sorting.py"
+  ];
+
+  disabledTests = [
+    # Only these classes in test_functional_misc.py require the browser fixture.
+    "TestDaemonizing"
+    "TestQueueRepair"
+    "TestShowLogging"
+
+    # Fetch the live SABnzbd wiki or measure internet speed.
+    "test_added_wiki_entries"
+    "test_internet_speed"
+
+    # Resolve or connect to public hosts in test_get_addrinfo.py.
+    "test_google_"
+    "test_ipv6_mapping"
+    "test_ipv6_only"
+    "test_nntp"
+  ];
 
   installPhase = ''
     runHook preInstall
