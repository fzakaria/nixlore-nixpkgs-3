From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sun, 20 May 2018 14:29:32 +0000
Message-ID: <39482.rc189461046@nixpkgs.nixlore.dev>
In-Reply-To: <39482.patch.e2f1a0575686@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.patch.e2f1a0575686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r189461046
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +      serviceConfig = {
> +        PermissionsStartOnly = true;
> +        Type = "forking";
> +        User = "meguca";
> +        Group = "meguca";
> +        WorkingDirectory = "${cfg.baseDir}";
> +        ExecStart = ''${pkgs.meguca}/bin/meguca${if cfg.reverseProxy != null then " -R ${cfg.reverseProxy}" else ""}${if cfg.sslCertificate != null then " -S ${cfg.sslCertificate}" else ""}${if cfg.listenAddress != null then " -a ${cfg.listenAddress}" else ""}${if cfg.cacheSize != null then " -c ${cfg.cacheSize}" else ""}${if cfg.postgresArgs != null then " -d  ${cfg.postgresArgs}" else ""}${if cfg.compressTraffic then " -g" else ""}${if cfg.assumeReverseProxy then " -r" else ""}${if cfg.httpsOnly then " -s" else ""} start'';

Can you break this into multiple lines for readability? You could make it a list that is joined by a spaces.
Also use `lib.optionalString` to add optional parameter.
