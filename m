From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 01:21:35 +0000
Message-ID: <43308.rc202871231@nixpkgs.nixlore.dev>
In-Reply-To: <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev> <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#discussion_r202871231
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -0,0 +1,111 @@
> [...]
> +      default = null;
> +      example = "127.0.0.1:8010";
> +      description = "Listen on a specific IP address and port.";
> +    };
> +
> +    importPaths = mkOption {
> +      type = types.nonEmptyListOf types.path;
> +      default = [ (cfg.dataDir + "/images") ];

I think it would be better to use `types.listOf types.path`, `default = []`, and always try to import `dataDir + "/images"`. if the user doesn't want to use it, they can just not put pictures in there, so this option is reserved for user specified directories.
