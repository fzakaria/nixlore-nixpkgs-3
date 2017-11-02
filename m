From: "Ruben Maher" <r@rkm.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] awsebcli: unbreak after cement update
Date: Thu, 02 Nov 2017 23:10:28 +0000
Message-ID: <31162.patch.054baf2cbe2d@nixpkgs.nixlore.dev>
In-Reply-To: <31162@nixpkgs.nixlore.dev>
References: <31162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31162/commits/054baf2cbe2dcab905e221b45fdbbb2fe794fc10
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awsebcli requests that the cement package be exactly at version 2.8.2 and won't
build without it.
---
 pkgs/tools/virtualization/awsebcli/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
index e43bc18ba70e..cb1285504d25 100644
--- a/pkgs/tools/virtualization/awsebcli/default.nix
+++ b/pkgs/tools/virtualization/awsebcli/default.nix
@@ -3,6 +3,16 @@ let
 
   localPython = python.override {
     packageOverrides = self: super: rec {
+      cement = super.cement.overridePythonAttrs (oldAttrs: rec {
+        version = "2.8.2";
+
+        src = super.fetchPypi {
+          inherit (oldAttrs) pname;
+          inherit version;
+          sha256 = "1li2whjzfhbpg6fjb6r1r92fb3967p1xv6hqs3j787865h2ysrc7";
+        };
+      });
+
       colorama = super.colorama.overridePythonAttrs (oldAttrs: rec {
         version = "0.3.7";
 
