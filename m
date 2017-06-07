From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.django cleanup
Date: Wed, 07 Jun 2017 09:42:38 +0000
Message-ID: <26397.c306745179@nixpkgs.nixlore.dev>
In-Reply-To: <26397@nixpkgs.nixlore.dev>
References: <26397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26397#issuecomment-306745179
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing works:

```diff
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2fa2c38ca3..4aa1988e3a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29,6 +29,9 @@ let
   isPyPy = python.executable == "pypy";
   isPy3k = strings.substring 0 1 python.pythonVersion == "3";
 
+  djangoOlder = versionOlder self.django.version;
+  djangoAtLeast = versionAtLeast self.django.version;
+
   callPackage = pkgs.newScope self;
 
   bootstrapped-pip = callPackage ../development/python-modules/bootstrapped-pip { };
@@ -68,7 +71,7 @@ let
 
 in {
 
-  inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k mkPythonDerivation buildPythonPackage buildPythonApplication;
+  inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k mkPythonDerivation buildPythonPackage buildPythonApplication djangoOlder djangoAtLeast;
   inherit fetchPypi callPackage;
   inherit sharedLibraryExtension;

```

but I am not sure this should make up to the entire `pythonPackage` set (most of the set do not care much about django).

Having

```nix
{buildPythonPackage,
 …
 , django, versionAtLeast
 …
}:
buildPythonPackage rec {
  …
  # disable for django-1.10 and later
  disabled = versionAtLeast django.version "1.10";
  …
}
```

could be just fine and readable (the error message presented to the interpreter should show it, the `disabled` uses assumes the cause is the version of the interpreter). I’ll try to go through it this noon or evening.
