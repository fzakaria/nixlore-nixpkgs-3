From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Wed, 16 Jan 2019 11:26:55 +0000
Message-ID: <53390.rc248245400@nixpkgs.nixlore.dev>
In-Reply-To: <53390.rc246291415@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev> <53390.rc246291415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#discussion_r248245400
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -167,7 +167,7 @@ let
>        if [ -z "$enableParallelBuilding" ]; then
>            export NIX_BUILD_CORES=1
>        fi
> -      getGoDirs "" | xargs -n1 -P $NIX_BUILD_CORES bash -c 'buildGoDir install "$@"' --

What startup time do you avoid? xargs needs to start and its bash too. A for loop stays within the same process and does not have the argument length limitation:

```bash
for pkg in getGoDirs ""; do
  buildGoDir install "$pkg"
done
```
