From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] python3Packages.async-upnp-client: 0.49.0 -> 0.49.1
Date: Wed, 30 Sep 2026 16:36:33 +0000
Message-ID: <568727.patch.814dea2a4650@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/814dea2a4650baff4be00cbf3af7f1f5676ca206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163633.7uIcKiNexVhBbMwd9ZLorjbs5hdV-iKNlNKxsEM-xF4@z>

Diff: https://github.com/StevenLooman/async_upnp_client/compare/0.49.0...0.49.1

Changelog: https://github.com/StevenLooman/async_upnp_client/blob/0.49.1/CHANGES.rst
---
 .../python-modules/async-upnp-client/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
index 47415d79dd1f..6603bcbbb9e1 100644
--- a/pkgs/development/python-modules/async-upnp-client/default.nix
+++ b/pkgs/development/python-modules/async-upnp-client/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "async-upnp-client";
-  version = "0.49.0";
+  version = "0.49.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StevenLooman";
     repo = "async_upnp_client";
     tag = version;
-    hash = "sha256-JwGLw5xsUjcHL0tgJ2HezgkE0jIIjxwMo1L4Qp0MUgk=";
+    hash = "sha256-nPuzZM5dCYFft4KHMYTPzQHn95YaJOef1jHOMdT+Qdo=";
   };
 
   build-system = [ setuptools ];
@@ -56,6 +56,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Tries to bind to multicast socket and fails to find proper interface
     "tests/test_ssdp_listener.py"
+    # no point in testing upstreams release workflow
+    "tests/test_release.py"
   ];
 
   pythonImportsCheck = [ "async_upnp_client" ];
