From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sun, 27 May 2018 22:09:34 +0000
Message-ID: <39482.rc191089255@nixpkgs.nixlore.dev>
In-Reply-To: <39482.rc191089201@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.rc191089201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r191089255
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

tracked here: https://github.com/bakape/meguca/issues/729
