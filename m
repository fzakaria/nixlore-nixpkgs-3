From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.langsmith: skip some more broken tests
Date: Sat, 12 Dec 2026 15:19:27 +0000
Message-ID: <601400.patch.4c53cd2c739e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/4c53cd2c739e98cb15beac6092c17e28f22f27dc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151927.sUUJpBSjG081MBmsnLEhhvZIx8wFkywVTCkTW0AMewU@z>

---
 pkgs/development/python-modules/langsmith/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index db3c417f3486..833905478bc7 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -117,6 +117,9 @@ buildPythonPackage (finalAttrs: {
 
     # "Invalid http_client" argument
     "test_session_write_uses_v1"
+
+    # broken with latest opentelemetry-sdk
+    "test_default_size_audio_fits_one_otlp_request"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # flaky (timing sensitive)
@@ -145,6 +148,9 @@ buildPythonPackage (finalAttrs: {
 
     # fragile: fails on schema changes in anthropic api
     "tests/unit_tests/wrappers/test_openai_agents_api.py"
+
+    # broken with latest httpx2
+    "tests/unit_tests/test_async_client.py"
   ];
 
   pythonImportsCheck = [ "langsmith" ];
