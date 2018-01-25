From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Fix corrupted .rlib files caused by stripping on Darwin
Date: Thu, 25 Jan 2018 03:52:51 +0000
Message-ID: <34227.rc163744758@nixpkgs.nixlore.dev>
In-Reply-To: <34227.rc163698107@nixpkgs.nixlore.dev>
References: <34227@nixpkgs.nixlore.dev> <34227.rc163698107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34227#discussion_r163744758
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -37,6 +37,9 @@ stdenv.mkDerivation {
>    # The build will fail at the very end on AArch64 without this.
>    dontUpdateAutotoolsGnuConfigScripts = if stdenv.isAarch64 then true else null;
>  
> +  # Running the default `strip -S` command corrupts the .rlib files.
> +  dontStrip = if stdenv.isDarwin then true else null;

It's probably still desirable to strip the regular libraries in `lib`, as well as `bin`. We could copy the logic from strip.sh and modify it to skip `.rlib` files on all platforms:
```nix
{
stripDebugList = [ "bin" ];
preInstall = ''
  find lib -type f ! -name '*.rlib' -print0 | xargs -0 ${xargsFlags:--r} $stripCmd $commonStripFlags ${stripDebugFlags:--S} 2>/dev/null || true
'';
}
```
Or even modify strip.sh to have an extra filter argument?

Happy to go with any recommendation here. Just so long as `.rlib` files are excluded.
