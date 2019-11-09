From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pymc3 does not install on macos
Date: Sat, 09 Nov 2019 06:43:37 +0000
Message-ID: <73034.c552072189@nixpkgs.nixlore.dev>
In-Reply-To: <73034@nixpkgs.nixlore.dev>
References: <73034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73034#issuecomment-552072189
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue too. My workaround was to just disable the wrapper:
```diff
diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
index b2d0aaa5b6b..a27c7b7ca63 100644
--- a/pkgs/development/python-modules/Theano/default.nix
+++ b/pkgs/development/python-modules/Theano/default.nix
@@ -54,7 +54,7 @@ in buildPythonPackage rec {
     sha256 = "35c9bbef56b61ffa299265a42a4e8f8cb5a07b2997dabaef0f8830b397086913";
   };
 
-  postPatch = ''
+  postPatch = stdenv.lib.optionalString false ''
     substituteInPlace theano/configdefaults.py \
       --replace 'StrParam(param, is_valid=warn_cxx)' 'StrParam('\'''${cxx_compiler}'\''', is_valid=warn_cxx)' \
       --replace 'rc == 0 and config.cxx != ""' 'config.cxx != ""'
```

cc @twhitehead
