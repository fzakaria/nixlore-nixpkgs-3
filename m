From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 01:24:27 +0000
Message-ID: <43308.rc202871579@nixpkgs.nixlore.dev>
In-Reply-To: <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev> <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#discussion_r202871579
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -0,0 +1,111 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        # Ensure folder exists and permissions are correct
> +        mkdir -p ${cfg.dataDir}/images ${concatStringsSep " " cfg.importPaths}
> +        chmod 750 ${cfg.dataDir}
> +        chown -R hydron:hydron ${cfg.dataDir}

nit: `"` around `${cfg.dataDir}`, will make bash happy with some weird directory names.
