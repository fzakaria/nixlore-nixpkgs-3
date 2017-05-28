From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/generic: add missing PATHs to GOPATH when using nix-shell
Date: Sun, 28 May 2017 22:43:34 +0000
Message-ID: <26176.rc118851440@nixpkgs.nixlore.dev>
In-Reply-To: <26176.rc118851242@nixpkgs.nixlore.dev>
References: <26176@nixpkgs.nixlore.dev> <26176.rc118851242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26176#discussion_r118851440
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -198,7 +198,7 @@ go.stdenv.mkDerivation (
>       ln -s "${dep.src}" "$d/src/${dep.goPackagePath}"
>    ''
>    ) goPath) + ''
> -    export GOPATH="$d:$GOPATH"
> +    export GOPATH=${lib.concatStringsSep ":" ( ["$d"] ++ ["$GOPATH"] ++ ["$PWD"] ++ extraSrcPaths)}


```
(12:47) <  qknight_> if 'go build' yields: cannot find package "nixcloud/backend/root" in any of and my project is src/nixcloud/backends then i simply lack a entry in GOPATH with the absolute path to the 
                     parent of 'src', right?
(12:47) <  qknight_> because if i add this, it compiles
(12:47) -!- Poky [~michal@ip-89-177-75-53.net.upcbroadband.cz] has quit [Ping timeout: 268 seconds]
(12:48) <  qknight_> so that said, the project root must always be part of the GOPATH or is that wrong?
(12:48) -!- mperillo [~mperillo@host169-59-dynamic.43-79-r.retail.telecomitalia.it] has joined #go-nuts
(12:48) <      acln> qknight_: that is correct, all of your Go code usually lives under GOPATH.
```
