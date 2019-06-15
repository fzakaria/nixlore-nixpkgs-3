From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Sat, 15 Jun 2019 23:45:33 +0000
Message-ID: <57608.rc294062703@nixpkgs.nixlore.dev>
In-Reply-To: <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev> <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#discussion_r294062703
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -1,148 +1,151 @@
> [...]
> -      Music Player Daemon (MPD) is a flexible, powerful daemon for playing
> -      music. Through plugins and libraries it can play a variety of sound
> -      files while being controlled by its network protocol.
> -    '';
> -  };
> +      mesonFlags =
> +        map mkEnable features_ ++ map mkDisable (lib.subtractLists features_ (keys featureDependencies))
> +        ++ lib.optional (lib.any (x: x == "zeroconf") features_)

This would be better expressed as `builtins.elem "zeroconf" features_`
