From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply batched suggestions from code review
Date: Wed, 23 Dec 2026 22:13:09 +0000
Message-ID: <606669.patch.69a947d8c226@nixpkgs.nixlore.dev>
In-Reply-To: <606669@nixpkgs.nixlore.dev>
References: <606669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606669/commits/69a947d8c226990b7117410fe89a014cbd9508f6
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/ch/changedetection-io/package.nix           | 2 +-
 pkgs/development/python-modules/pyppeteer-ng/default.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index a3a3d0784b32..a533cbbb94fb 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -146,7 +146,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # The daylight saving tests set TZ, which needs a timezone database.
   preCheck = ''
-    export TZDIR=${python3Packages.tzdata}/${python3Packages.python.sitePackages}/tzdata/zoneinfo
+    export TZDIR=${tzdata}/share/zoneinfo
   '';
 
   # The autouse live_server fixture binds a socket for every test.
diff --git a/pkgs/development/python-modules/pyppeteer-ng/default.nix b/pkgs/development/python-modules/pyppeteer-ng/default.nix
index 882552523efd..b4e01183a579 100644
--- a/pkgs/development/python-modules/pyppeteer-ng/default.nix
+++ b/pkgs/development/python-modules/pyppeteer-ng/default.nix
@@ -115,7 +115,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyppeteer" ];
 
-  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Headless chrome/chromium automation library (unofficial port of puppeteer)";
