From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitinspector: add `checkInputs`
Date: Thu, 21 Dec 2017 11:17:59 +0000
Message-ID: <32934.patch.aa22a5cdd43c@nixpkgs.nixlore.dev>
In-Reply-To: <32934@nixpkgs.nixlore.dev>
References: <32934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32934/commits/aa22a5cdd43c062347bd30e83c96a7d851642340
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related #32244
---
 pkgs/applications/version-management/gitinspector/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/gitinspector/default.nix b/pkgs/applications/version-management/gitinspector/default.nix
index eea5242e6bcc..2428c6cebddd 100644
--- a/pkgs/applications/version-management/gitinspector/default.nix
+++ b/pkgs/applications/version-management/gitinspector/default.nix
@@ -11,6 +11,10 @@ python2Packages.buildPythonApplication rec {
     name = name + "-src";
   };
 
+  checkInputs = with python2Packages; [
+    unittest2
+  ];
+
   meta = with stdenv.lib; {
     homepage = https://github.com/ejwa/gitinspector;
     description = "Statistical analysis tool for git repositories";
