From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Tue, 04 May 2021 12:13:47 +0000
Message-ID: <80068.rc625729047@nixpkgs.nixlore.dev>
In-Reply-To: <80068.rc613275987@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.rc613275987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r625729047
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -281,9 +281,13 @@ rec {
>        '');
>      in
>      runCommand name {} ''
> -      mkdir -p $out
>        cd ${result}
> -      cp layer.tar json VERSION $out

It seems that these files are part of the buildLayered-style layer derivation output format.
`1.0` might be a good default `VERSION`
I don't know what should be in `json`, but perhaps that can be filled in as well.

We should try to unify `dockerTools`, not add more corner cases.
