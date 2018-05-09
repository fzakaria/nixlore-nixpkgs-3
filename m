From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Wed, 09 May 2018 22:06:55 +0000
Message-ID: <40167.rc187190062@nixpkgs.nixlore.dev>
In-Reply-To: <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev> <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#discussion_r187190062
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +      preStart = ''
> +        mkdir -p ${cfg.dataDir}
> +        chown -R arangodb:arangodb ${cfg.dataDir}
> +        '';
> +
> +      script = ''
> +        exec arangod \

Instead of `exec arangod` you can do `exec ${pkgs.arangodb}/bin/arangod`. That will pull in `arangodb` as a dependency with no need for `environment.systemPackages = [ pkgs.arangodb ];` If a user wants to use other binaries in the package (client tools perhaps), he/she can then add the package explicitly either system wide or through `nix-env`.
