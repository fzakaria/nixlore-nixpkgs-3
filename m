From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renoise: add mpg123 to runtime deps
Date: Mon, 26 Nov 2018 13:43:31 +0000
Message-ID: <47435.rc236258279@nixpkgs.nixlore.dev>
In-Reply-To: <47435.patch.254fd85d7d03@nixpkgs.nixlore.dev>
References: <47435@nixpkgs.nixlore.dev> <47435.patch.254fd85d7d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47435#discussion_r236258279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -56,11 +58,12 @@ stdenv.mkDerivation rec {
>      ln -s $out/renoise $out/bin/renoise
>  
>      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/lib $out/renoise

I thought it uses the binary from `mpg123`. If it uses a library from that package, it is better to extend the `patchelf` command above:

```
patchelf \
   --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
   --set-rpath $out/lib:${mpg123}/lib \
   $out/renoise
```
