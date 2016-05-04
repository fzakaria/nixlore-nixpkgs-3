From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Yi is broken
Date: Wed, 04 May 2016 09:28:42 +0000
Message-ID: <14967.c216810092@nixpkgs.nixlore.dev>
In-Reply-To: <14967@nixpkgs.nixlore.dev>
References: <14967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14967#issuecomment-216810092
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need this:

``` diff
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 6cdd047..3af5a74 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation {
         ccLDFlags+=" -L${cc_solib}/lib64"
         ccCFlags+=" -B${cc_solib}/lib64"
       fi
-      ccLDFlags+=" -L${cc_solib}/lib"
+      ccLDFlags+=" -B${cc_solib}/lib"

       ${optionalString cc.langVhdl or false ''
         ccLDFlags+=" -L${zlib.out}/lib"
```

According to `man gcc`, directories with libraries for the compiler itself should be specified by `-B`. `--print-file-name=libstdc++.so` seems to work after I add that flag. (This is a stdenv rebuild, unfortunately.)
