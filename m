From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sun, 22 Dec 2019 00:50:24 +0000
Message-ID: <73959.rc360675366@nixpkgs.nixlore.dev>
In-Reply-To: <73959.rc349870358@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev> <73959.rc349870358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#discussion_r360675366
X-GitHub-Login: aanderse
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

I noticed that `runDir` isn't even being used, so this option can be removed.
