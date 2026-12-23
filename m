From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python3Packages.alexapy: 1.35.0 -> 1.40.1
Date: Wed, 23 Dec 2026 16:08:15 +0000
Message-ID: <606534.patch.52d19bbc9a85@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/52d19bbc9a85db0b0e6f77df90782803a30ba01a
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160815.7yimW6X6GlfaAQcsZx1WxLCsX9jz2yBlDzPDATYXn5c@z>

---
 pkgs/development/python-modules/alexapy/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index 807572269ca8..03875d5b6c79 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -9,6 +9,7 @@
   certifi,
   cryptography,
   fetchFromGitLab,
+  httpx,
   poetry-core,
   pyotp,
   requests,
@@ -18,18 +19,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alexapy";
-  version = "1.35.0";
+  version = "1.40.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LIjO/79Tk3JhbDD/ZTfy8wCiEc1P9HuukgMjIBt7PVw=";
+    hash = "sha256-jnqE41eL3SHOpSb6q97yGVkr8k+aEsr9lr0EfcOMffE=";
   };
 
-  pythonRelaxDeps = [ "aiofiles" ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -40,11 +39,13 @@ buildPythonPackage (finalAttrs: {
     beautifulsoup4
     certifi
     cryptography
+    httpx
     pyotp
     requests
     simplejson
     yarl
-  ];
+  ]
+  ++ httpx.optional-dependencies.http2;
 
   pythonImportsCheck = [ "alexapy" ];
 
