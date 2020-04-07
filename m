From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak_server: 3.11.0 -> 3.12.1
Date: Tue, 07 Apr 2020 18:57:37 +0000
Message-ID: <84641.rc405041075@nixpkgs.nixlore.dev>
In-Reply-To: <84641.patch.623ba8239d53@nixpkgs.nixlore.dev>
References: <84641@nixpkgs.nixlore.dev> <84641.patch.623ba8239d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84641#discussion_r405041075
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
> @@ -4,12 +4,12 @@ let
> [...]
> +  version = "3.12.1";
>  
>    src = fetchurl {
>      url = "https://files.teamspeak-services.com/releases/server/${version}/teamspeak3-server_linux_${arch}-${version}.tar.bz2";
>      sha256 = if stdenv.is64bit
> -      then "18hsr119dq46rvhz5sb9snn2gfxwiig37g6bfzk24x6wlga3xihq"
> +      then "1dxbnk12ry6arn1p38hpv5jfak55pmfmxkkl7aihn3sp1aizpgyg"
>        else "1lyazw328azi0asvgvcsxglc1saqih6ss0g8pc8f5pzqngk9p953";

```suggestion
      else "0nfzx7pbzd95a7v08g29l84sc0lnv9fx8vz3mrmzhs0xqn9gxdkq";
```
Tested with `nix-build -A pkgsi686Linux.teamspeak_server`
