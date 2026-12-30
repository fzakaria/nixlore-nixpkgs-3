From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cometx: 3.6.11 -> 3.6.15
Date: Wed, 30 Dec 2026 17:19:40 +0000
Message-ID: <609508.patch.8aea6d0321f2@nixpkgs.nixlore.dev>
In-Reply-To: <609508@nixpkgs.nixlore.dev>
References: <609508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609508/commits/8aea6d0321f217c2b029590ffc44ecbbe5935c48
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cometx/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cometx/default.nix b/pkgs/development/python-modules/cometx/default.nix
index 31eab739194c..add60e40bfc6 100644
--- a/pkgs/development/python-modules/cometx/default.nix
+++ b/pkgs/development/python-modules/cometx/default.nix
@@ -16,18 +16,19 @@
   reportlab,
   streamlit,
   boto3,
+  plotly,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "cometx";
-  version = "3.6.11";
+  version = "3.6.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "comet-ml";
     repo = "cometx";
     tag = finalAttrs.version;
-    hash = "sha256-NVgH0s/Fx4aetnLjKJYaUiuPXccr/YAfcya/ZcED2gU=";
+    hash = "sha256-NG3lVpAAydxnm2COeQ6e6zZxb/5EDqm9qy3G/dLpuC0=";
   };
 
   build-system = [ setuptools ];
@@ -46,6 +47,7 @@ buildPythonPackage (finalAttrs: {
     reportlab
     streamlit
     boto3
+    plotly
   ];
 
   # WARNING: Running the tests will create experiments, models, assets, etc.
