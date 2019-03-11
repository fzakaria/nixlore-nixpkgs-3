From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pius: 2.2.6 -> 2.2.7
Date: Mon, 11 Mar 2019 13:24:26 +0000
Message-ID: <57366.c471536499@nixpkgs.nixlore.dev>
In-Reply-To: <57366@nixpkgs.nixlore.dev>
References: <57366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57366#issuecomment-471536499
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot test this because `pius` is broken in nixpkgs master and in the current nixpkgs release due to a missing dependency on `pythonPackages.six`:
```
[kier@coloris:/tmp]$ $(nix-build '<nixpkgs>' -A pius --no-out-link)/bin/pius
Traceback (most recent call last):
  File "/nix/store/r59whc1s9l6ik2fh0bj67d5l3kpxb9xn-pius-2.2.6/bin/.pius-wrapped", line 28, in <module>
    from six.moves import input
ImportError: No module named six.moves
```
Annoyingly, `pius` still uses `distutils` rather than `setuptools` which seems to happily install the package without checking that its dependencies are installed.

This is easily fixed by the below patch. What is the etiquette for applying fixes to `r-ryantm` PRs? Do I fork the branch that this PR is intending to merge and create a new PR of my own? EDIT: since the fix is unrelated to this PR, I'll create a separate PR that doesn't build off of this one.
```patch
diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
index 2a48bf2c2c6..465fcf36a77 100644
--- a/pkgs/tools/security/pius/default.nix
+++ b/pkgs/tools/security/pius/default.nix
@@ -19,6 +19,7 @@ pythonPackages.buildPythonApplication {
   '';
 
   buildInputs = [ perl ];
+  propagatedBuildInputs = with pythonPackages; [ six ];
 
   meta = {
     homepage = https://www.phildev.net/pius/;
```
