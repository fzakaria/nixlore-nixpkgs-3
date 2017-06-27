From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.buildImage: configurable timestamp
Date: Tue, 27 Jun 2017 20:14:29 +0000
Message-ID: <26911.rc124383139@nixpkgs.nixlore.dev>
In-Reply-To: <26911.patch.54419f301633@nixpkgs.nixlore.dev>
References: <26911@nixpkgs.nixlore.dev> <26911.patch.54419f301633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26911#discussion_r124383139
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -380,14 +380,16 @@ rec {
> [...]
>    }:
>  
>      let
>        baseName = baseNameOf name;
>  
>        # Create a JSON blob of the configuration. Set the date to unix zero.
>        baseJson = writeText "${baseName}-config.json" (builtins.toJSON {
> -        created = "1970-01-01T00:00:01Z";

you can use `inherit config created;` here
