From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: Fix runtime
Date: Fri, 13 Sep 2019 23:00:12 +0000
Message-ID: <68713.patch.b7f54d4ffac9@nixpkgs.nixlore.dev>
In-Reply-To: <68713@nixpkgs.nixlore.dev>
References: <68713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68713/commits/b7f54d4ffac95e09f17bfa4a611091ebc023bf03
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed pkg_resources module, which apparently comes from setuptools
according to https://stackoverflow.com/a/10538412/6605742
---
 pkgs/servers/radicale/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/radicale/default.nix b/pkgs/servers/radicale/default.nix
index 90e27b2907e5..da55131773be 100644
--- a/pkgs/servers/radicale/default.nix
+++ b/pkgs/servers/radicale/default.nix
@@ -22,6 +22,7 @@ python3.pkgs.buildPythonApplication rec {
     vobject
     python-dateutil
     passlib
+    setuptools
   ];
 
   checkInputs = with python3.pkgs; [
