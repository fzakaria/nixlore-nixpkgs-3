From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.buildEnv doesn't work with multiple outputs
Date: Tue, 21 Nov 2017 14:21:16 +0000
Message-ID: <31857.c346040641@nixpkgs.nixlore.dev>
In-Reply-To: <31857@nixpkgs.nixlore.dev>
References: <31857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31857#issuecomment-346040641
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit is 28299f669adc41e5278372cad952fb1e1165b44b, see also https://github.com/NixOS/nixpkgs/commit/28299f669adc41e5278372cad952fb1e1165b44b#commitcomment-24598769.

```
$ cat /nix/store/cq0y7mcjcbz78b0w78ppfx2sw671n8fk-python3.6-requests-toolbelt-0.8.0/nix-support/propagated-native-build-inputs 
/nix/store/3yiag2s388zkvw1mi3mglj97bmjm2qv2-python3.6-requests-2.18.4-dev /nix/store/166s7l3yjqfc8dj5hfqjb09dbfvp1850-python3-3.6.3 /nix/store/hq27hydp4jnwa0kbccim6ghbd9l6h6q8-python3.6-setuptools-36.6.0 
```
And the `dev` output of `requests` does not depend on `out`.

The following solves your issue:
```
$ git diff
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index f42caf92c17..9bbff77d549 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -1,6 +1,6 @@
 { stdenv, python, buildEnv, makeWrapper
 , extraLibs ? []
-, extraOutputsToInstall ? []
+, extraOutputsToInstall ? [ "out" ]
 , postBuild ? ""
 , ignoreCollisions ? false }:
```
