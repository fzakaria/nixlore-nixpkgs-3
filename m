From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 01:27:51 +0000
Message-ID: <43308.rc202872004@nixpkgs.nixlore.dev>
In-Reply-To: <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev> <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#discussion_r202872004
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -0,0 +1,111 @@
> [...]
> +      };
> +    };
> +
> +    systemd.services.hydron-fetch = {
> +      description = "Import paths into hydron and fetch tags";
> +
> +      script = ''
> +        ${pkgs.hydron}/bin/hydron import ${concatStringsSep " " cfg.importPaths}

Along with the `importPaths` suggestion, you can add `"${dataDir}/imports"` here. Also: You can use `lib.escapeShellArgs cfg.importPaths` here instead to handle the escaping. (`lib.escapeShellArg` *could* be used as well for the `mkdir` above, maybe a bit excessive though)
