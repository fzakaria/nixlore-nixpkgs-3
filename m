From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sun, 27 May 2018 22:06:25 +0000
Message-ID: <39482.rc191089201@nixpkgs.nixlore.dev>
In-Reply-To: <39482.patch.e2f1a0575686@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.patch.e2f1a0575686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r191089201
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -0,0 +1,158 @@
> [...]
> +        ${pkgs.sudo}/bin/sudo -u ${postgres.superUser} ${postgres.package}/bin/createdb \
> +          -T template0 -E UTF8 -O meguca meguca || true
> +      '';
> +
> +    script = ''
> +      cd ${cfg.baseDir}
> +
> +      ${pkgs.meguca}/bin/meguca -d "$(cat ${cfg.postgresArgsFile})"\

Too bad the password is not cleared in meguca and visible to any other process such as top:

/nix/store/7l3naj8wdpg9akp8bjps4nwl863nb216-meguca-unstable-2018-05-26-bin/bin/meguca -d user=meguca password=meguca dbname=meguca sslmode=disable start

This is an upstream issue however and should not be fixed in this pull request.
