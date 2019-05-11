From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sat, 11 May 2019 07:25:42 +0000
Message-ID: <56265.rc283085877@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc267020491@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc267020491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r283085877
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

> A great solution (IMO) is to no longer provide users the option to specify state, configuration, runtime, and log directories. Other distros don't provide this option. It seems to have become a bit of a pattern in nixos to provide a stateDir option just because "we can" (which is not justification for doing so).

I don't think this configuration is valid.
First of, other distros usually give the user the option to change configuration anyway they want to via mutable `etc`.
Second, and I think this is the most relevant, other distros do not change configuration under the covers but instead prompt for feedback if they detect differences in configuration that would otherwise be overridden. This is not something we should strive to do, naturally.
Since I consider state THE most important, critical and most difficult part to handle correctly on any running system, taking away control over managing state feels like a really bad idea to me.
