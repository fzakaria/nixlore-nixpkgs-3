From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Tue, 19 Mar 2019 17:49:23 +0000
Message-ID: <56265.rc267020491@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267020491
X-GitHub-Login: zimbatm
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

I don't think this is the right way either. I'm sure it will be working but it has multiple issues as well:
* the name: surely the dataDir shouldn't be treated like a tmpdir
* the location: this service now includes all of the rules of all of the services. It's going to be hard to determine what rule is used for what service. Looking at the mdp unit won't give much clue to the ties with this service.
