From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] pkgs/python/python-packages-base: inline variables and partially apply
Date: Tue, 24 Nov 2026 19:50:44 +0000
Message-ID: <592689.patch.2af6bf9aa1b9@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/2af6bf9aa1b9f1096feb14285b5d9f27373cafb5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/python-packages-base.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 6d6e625cc4e1..6d0cf8c2ec21 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -156,11 +156,15 @@ let
 
   # Get list of required Python modules given a list of derivations.
   requiredPythonModules =
+    let
+      defaultModules = [ python ];
+      getRequiredModules = catAttrs "requiredPythonModules";
+    in
     drvs:
     let
       modules = filter hasPythonModule drvs;
     in
-    unique ([ python ] ++ modules ++ concatLists (catAttrs "requiredPythonModules" modules));
+    unique (defaultModules ++ modules ++ concatLists (getRequiredModules modules));
 
   # Create a PYTHONPATH from a list of derivations. This function recurses into the items to find derivations
   # providing Python modules.
