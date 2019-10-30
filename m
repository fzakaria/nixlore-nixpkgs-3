From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: add dependency on python xattr package
Date: Wed, 30 Oct 2019 00:19:36 +0000
Message-ID: <72239.rc340384801@nixpkgs.nixlore.dev>
In-Reply-To: <72239.patch.ea2c7eabcf15@nixpkgs.nixlore.dev>
References: <72239@nixpkgs.nixlore.dev> <72239.patch.ea2c7eabcf15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72239#discussion_r340384801
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -35,7 +35,7 @@ python3Packages.buildPythonApplication rec {
>    #
>    # Still missing these tools: abootimg docx2txt dumpxsb enjarify js-beautify lipo oggDump otool procyon-decompiler Rscript wasm2wat zipnode
>    # Also these libraries: python3-guestfs
> -  pythonPath = with python3Packages; [ debian libarchive-c python_magic tlsh rpm ] ++ [
> +  pythonPath = with python3Packages; [ debian libarchive-c python_magic tlsh rpm xattr ] ++ [

I think it should be [`pyxattr`](https://salsa.debian.org/reproducible-builds/diffoscope/blob/7583af27272fce16d413ad0ca6c79745180f68d3/setup.py#L66)
```suggestion
  pythonPath = with python3Packages; [ debian libarchive-c python_magic tlsh rpm pyxattr ] ++ [
```
