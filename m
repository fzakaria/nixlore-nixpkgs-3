From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sat, 11 May 2019 07:51:24 +0000
Message-ID: <56265.rc283086607@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc267020491@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc267020491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r283086607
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

>     * the name: surely the dataDir shouldn't be treated like a tmpdir

I agree with this. The semantics of the systemd.tmpfiles is clearly towards storage of volatile data, eg.

> systemd-tmpfiles uses this configuration to create volatile files and directories during boot and to do periodic cleanup afterwards.

> d  Create a directory. The mode and ownership will be adjusted if specified. Contents of this directory are subject to time based cleanup if the age argument is specified. 

Using tempfile as a manner to store persistent state is at the very least unexpected by the maintainer of a system. It also feels a lot like a hack that is used not because of correctness but because it's conveniently available. Since this change will impact how user data is stored and handled, relying on the implementation instead of the intention of a systemd feature makes me nervous.
