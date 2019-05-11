From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sat, 11 May 2019 08:15:59 +0000
Message-ID: <56265.rc283087206@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc267020491@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc267020491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r283087206
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -158,18 +158,18 @@ in {
>        };
>      };
>  
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
> +      "d '${cfg.playlistDirectory}' - ${cfg.user} ${cfg.group} - -"
> +    ];

@kampka regarding the semantics of tmpfiles: https://github.com/systemd/systemd/issues/12447
TLDR: tmpfiles is perfectly fine for managing stateful things.

> First of, other distros usually give the user the option to change configuration anyway they want to via mutable etc.

This PR is about letting systemd handle the initial creation of `StateDirectory`, `LogsDirectory` and `RuntimeDirectory`, and the fs structure inside (if the service doesn't set it up on its own).
We rely on the "native" systemd primitives here, as they provide a much more declarative way in describing the file structures and permissions than PreStart shell scripts.

This doesn't take away options to provide an alternative location for storing state, the fact we provided these options simply makes things a bit more complex than it should be. As `StateDirectory` needs to be inside `/var/lib/…` we use tmpfiles to set up the state directory  too, when its location could (in theory) be outside of `/var/lib`.

Please also see https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264065847.

A way to clean that up any further might be to (bind-)mount whatever state directory is chosen to the native `StateDirectory` location, but IMHO thats out of the scope of this PR.
