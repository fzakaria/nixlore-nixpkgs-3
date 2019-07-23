From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.moto's dependencies collide with each other
Date: Tue, 23 Jul 2019 22:02:14 +0000
Message-ID: <65287.c514400397@nixpkgs.nixlore.dev>
In-Reply-To: <65287@nixpkgs.nixlore.dev>
References: <65287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65287#issuecomment-514400397
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmm this worked

```patch
diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index 65663c3e3f6..3a7f6316033 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, fetchPypi, jinja2, werkzeug, flask, cfn-lint
+{ buildPythonPackage, fetchPypi, jinja2, werkzeug, flask, cfn-lint, lib, isPy3k
 , requests, pytz, backports_tempfile, cookies, jsondiff, botocore, aws-xray-sdk, docker, responses
 , six, boto, httpretty, xmltodict, nose, sure, boto3, freezegun, dateutil, mock, pyaml, python-jose }:
 
@@ -33,14 +33,15 @@ buildPythonPackage rec {
     xmltodict
     mock
     pyaml
-    backports_tempfile
     cookies
     jsondiff
     botocore
     docker
     responses
     python-jose
-  ];
+  ] ++ (lib.optionals (!isPy3k) [
+    backports_tempfile
+  ]);
 
   checkInputs = [ boto3 nose sure freezegun ];
```

Is this an acceptable fix?
