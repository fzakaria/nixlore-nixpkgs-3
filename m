From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.aiobiketrax: relax python-dateutil
Date: Fri, 28 Aug 2026 20:54:59 +0000
Message-ID: <557507.patch.6a62ec235c73@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/6a62ec235c73a8c2d8bdeade43503a170eb0468d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205459.1UnCsyLhLILOKa5-eHne4WWMHjyTnTxYVIaZD_RrBWk@z>

---
 pkgs/development/python-modules/aiobiketrax/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiobiketrax/default.nix b/pkgs/development/python-modules/aiobiketrax/default.nix
index f521f8b1c7ef..0f1abf033e2f 100644
--- a/pkgs/development/python-modules/aiobiketrax/default.nix
+++ b/pkgs/development/python-modules/aiobiketrax/default.nix
@@ -28,7 +28,10 @@ buildPythonPackage rec {
       --replace-fail "auth0.v3" "auth0"
   '';
 
-  pythonRelaxDeps = [ "auth0-python" ];
+  pythonRelaxDeps = [
+    "auth0-python"
+    "python-dateutil"
+  ];
 
   build-system = [ poetry-core ];
 
