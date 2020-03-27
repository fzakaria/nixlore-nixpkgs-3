From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: add darwin support
Date: Fri, 27 Mar 2020 17:24:33 +0000
Message-ID: <83469.rc399424966@nixpkgs.nixlore.dev>
In-Reply-To: <83469.patch.39921bd43ba6@nixpkgs.nixlore.dev>
References: <83469@nixpkgs.nixlore.dev> <83469.patch.39921bd43ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83469#discussion_r399424966
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mame/default.nix b/pkgs/misc/emulators/mame/default.nix
> @@ -58,16 +70,16 @@ in mkDerivation {
> [...]
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      description = "Is a multi-purpose emulation framework";
>      homepage = https://www.mamedev.org/;
>      license = with licenses; [ bsd3 gpl2Plus ];
> -    platforms = [ "x86_64-linux" "i686-linux" ];
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.unix;
    # makefile needs fixes for install target
    badPlatforms = [ "aarch64-linux" ];
```
