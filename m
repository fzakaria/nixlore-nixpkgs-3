From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sat, 11 May 2019 08:35:13 +0000
Message-ID: <56265.rc283087779@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc267020491@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc267020491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r283087779
X-GitHub-Login: kampka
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

> @kampka regarding the semantics of tmpfiles: [systemd/systemd#12447](https://github.com/systemd/systemd/issues/12447)
> TLDR: tmpfiles is perfectly fine for managing stateful things.

I was not aware of that issue, but I agree with it.

> This doesn't take away options to provide an alternative location for storing state, the fact we provided these options simply makes things a bit more complex than it should be. As `StateDirectory` needs to be inside `/var/lib/…` we use tmpfiles to set up the state directory too, when its location could (in theory) be outside of `/var/lib`.

The reason why I joined this discussion was because I is used as a point of reference in other PRs to make a case for not having configurable state directories in the first place (https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-491443263) which is also a topic that was raised in this PR, see https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264065847

As I have a strong opinion about giving users control (options) about how to handle space, my main intend was making that heard, not challenge the scope of the PR.
