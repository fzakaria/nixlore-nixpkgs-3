From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Wed, 14 Apr 2021 16:11:44 +0000
Message-ID: <80068.rc613386570@nixpkgs.nixlore.dev>
In-Reply-To: <80068.rc613275987@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.rc613275987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r613386570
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

It was introduced here https://github.com/NixOS/nixpkgs/pull/63865/files#r613386178
