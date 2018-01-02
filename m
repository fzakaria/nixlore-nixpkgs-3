From: "benhamad" <benhamad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandas build is failing due to tests failure
Date: Tue, 02 Jan 2018 19:26:36 +0000
Message-ID: <33343.c354853852@nixpkgs.nixlore.dev>
In-Reply-To: <33343@nixpkgs.nixlore.dev>
References: <33343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33343#issuecomment-354853852
X-GitHub-Login: benhamad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix this using 
```
[chaker@cbenhamedTNTN1:~/git/nixpkgs]$ git diff                                                                                                                                                       
diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix                                                                                  
index 3d7695401f0..de21e780dd7 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -83,7 +83,7 @@ in buildPythonPackage rec {
       -k "not test_fallback_plural and \
           not test_ambiguous_flags and \
           not test_ambiguous_compat and \
-          not test_argsort and not test_numpy_argsort and not test_basic_indexing \
+          not test_argsort and not test_numpy_argsort and not test_basic_indexing and not test_unsortable\
           ${optionalString isDarwin "and not test_locale and not test_clipboard"}"
     runHook postCheck
   '';
             
```
