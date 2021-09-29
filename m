From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Wed, 29 Sep 2021 07:41:33 +0000
Message-ID: <80068.rc718237958@nixpkgs.nixlore.dev>
In-Reply-To: <80068.rc613275987@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.rc613275987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r718237958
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

I've removed this logic because it wasn't in the original definition, the name suggests that it's a fairly generic function and this uncluttering logic was too specific, yet unnecessary when making `createEmptyImage` write to a non-$out location.
