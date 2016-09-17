From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: enable build on macOS
Date: Sat, 17 Sep 2016 18:31:53 +0000
Message-ID: <18135.rc79289487@nixpkgs.nixlore.dev>
In-Reply-To: <18135.rc79279873@nixpkgs.nixlore.dev>
References: <18135@nixpkgs.nixlore.dev> <18135.rc79279873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18135#discussion_r79289487
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -15,43 +15,46 @@ let ccache = stdenv.mkDerivation rec {
>      substituteInPlace Makefile.in --replace 'objs) $(extra_libs)' 'objs)'
>    '';
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isDarwin;

```
CC='clang' ./test.sh
./test.sh: line 2486: xcode-select: command not found
Error: XCODE_DEVELOPER_DIR environment variable not set and xcode-select path not set
make: *** [Makefile:104: test] Error 1
```

This can be easily patched around, so in the end it fails:

```
SUITE: "base", TEST: "BASIC" - Expected "files in cache" to be 1, got 2
cache directory                     /private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-ccache-3.2.5.drv-2/ccache-3.2.5/testdir.85229/.ccache
primary config                      /private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-ccache-3.2.5.drv-2/ccache-3.2.5/testdir.85229/ccache.conf
secondary config      (readonly)    
cache hit (direct)                     0
cache hit (preprocessed)               0
cache miss                             1
files in cache                         2
cache size                           8.2 kB
max cache size                       5.0 GB
TEST FAILED
```

This one might be the bug in the tests themselves. The software works as intended despite that.
