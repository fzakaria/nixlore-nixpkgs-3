From: "aristaeus" <aristaeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sun, 24 Nov 2019 00:46:48 +0000
Message-ID: <73959.rc349897359@nixpkgs.nixlore.dev>
In-Reply-To: <73959.rc349870358@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev> <73959.rc349870358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#discussion_r349897359
X-GitHub-Login: aristaeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
> @@ -4,31 +4,130 @@ with lib;
> [...]
> +      description = "The directory where awstats data will be stored.";
>      };
> 
> -    extraConfig = mkOption {
> -      type = types.lines;
> -      default = "";
> -      description = "Extra configuration to be appendend to awstats.conf.";
> +    runDir = mkOption {

The web stats don't need a runtime directory - this is just for the mail. It stores a cursor for where the logs were last analysed up to, which isn't transient.

I don't see why that can't go in /var, so I moved it there. @griff do you have any comments?
