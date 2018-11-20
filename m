From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Tue, 20 Nov 2018 00:23:14 +0000
Message-ID: <48423.rc234831154@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc234826006@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc234826006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234831154
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  cfg = config.services.beesd;
> +
> +  fsOptions = with types; {
> +    options.spec = mkOption {
> +      type = str;
> +      description = ''
> +        Specification usable by findmnt; ie. LABEL=foo, UUID=bar, etc.

Is the new verbiage better? It's hard to provide a complete example here without just referring to the findmnt documentation.
