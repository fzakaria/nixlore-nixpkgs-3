From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Sat, 15 Jun 2019 23:43:19 +0000
Message-ID: <57608.rc294062659@nixpkgs.nixlore.dev>
In-Reply-To: <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev> <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#discussion_r294062659
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -1,148 +1,151 @@
> [...]
> -    longDescription = ''
> -      Music Player Daemon (MPD) is a flexible, powerful daemon for playing
> -      music. Through plugins and libraries it can play a variety of sound
> -      files while being controlled by its network protocol.
> -    '';
> -  };
> +      mesonFlags =
> +        map mkEnable features_ ++ map mkDisable (lib.subtractLists features_ (keys featureDependencies))

I kind of feel this would be more clear with `mkEnable` and `mkDisable` just be integrated directly as lambdas here, instead of having to go back up in the file to figure the way they're implemented. No strong feelings though.
