From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Sun, 13 Jan 2019 23:49:11 +0000
Message-ID: <53390.rc247368847@nixpkgs.nixlore.dev>
In-Reply-To: <53390.rc246291415@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev> <53390.rc246291415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#discussion_r247368847
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -167,7 +167,7 @@ let
>        if [ -z "$enableParallelBuilding" ]; then
>            export NIX_BUILD_CORES=1
>        fi
> -      getGoDirs "" | xargs -n1 -P $NIX_BUILD_CORES bash -c 'buildGoDir install "$@"' --

@Mic92 - I decided to keep the `xargs` instead of looping to avoid having to re-run the `go` compiler; if we're building a package with lots of Go modules, it avoids the startup time. I also want to keep the `xargs` command to ensure that we don't go past the maximum length of a command line for large packages.
