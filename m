From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Sat, 15 Jun 2019 23:40:59 +0000
Message-ID: <57608.rc294062620@nixpkgs.nixlore.dev>
In-Reply-To: <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev> <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#discussion_r294062620
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -1,148 +1,151 @@
> [...]
> -
>  let
> -  opt = stdenv.lib.optional;
> -  mkFlag = c: f: if c then "--enable-${f}" else "--disable-${f}";
> -  major = "0.20";
> -  minor = "23";
> +  major = "0.21";
> +  minor = "9";

I can't see a reason for the version to be kept in separate `major` and `minor` fields, instead of this just being `version`. AFAIR, @r-ryantm will do upgrades only when the version can be found in a block, so this would be losing an advantage of tooling for no gain that is clear to me.
