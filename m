From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiobiketrax: relax python-dateutil
Date: Fri, 01 Jan 2027 13:04:57 +0000
Message-ID: <610140.patch.6a62ec235c73@nixpkgs.nixlore.dev>
In-Reply-To: <610140@nixpkgs.nixlore.dev>
References: <610140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610140/commits/6a62ec235c73a8c2d8bdeade43503a170eb0468d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101130457.9IifWuAP-UiJZiTF23qgDylxP0wERwoFXkxAFJAgVHQ@z>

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
 
