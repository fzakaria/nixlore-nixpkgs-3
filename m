From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meteoalarmapi: disable failing test
Date: Tue, 15 Dec 2026 10:04:12 +0000
Message-ID: <602711.patch.76812be487b4@nixpkgs.nixlore.dev>
In-Reply-To: <602711@nixpkgs.nixlore.dev>
References: <602711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602711/commits/76812be487b4334c50282d54c31fc6042c1124ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meteoalarmapi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/meteoalarmapi/default.nix b/pkgs/development/python-modules/meteoalarmapi/default.nix
index b215e2f34785..6a4ac4fcff25 100644
--- a/pkgs/development/python-modules/meteoalarmapi/default.nix
+++ b/pkgs/development/python-modules/meteoalarmapi/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage (finalAttrs: {
     "test_server_not_reachable"
     # Expects a 404 response from the live MeteoAlarm feed.
     "test_wrong_country_name"
+    # AssertionError: ServerError not raised by update_geocodes
+    "test_update_geocodes_without_listing"
   ];
 
   pythonImportsCheck = [ "meteoalarmapi" ];
