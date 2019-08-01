From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 16:22:38 +0000
Message-ID: <65397.rc309785412@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309785412
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +      vHosts = unique (remove null (mapAttrsToList (_k: v: v.webHost) cfg.domains));
> +      hostLocations = host: mapAttrsToList (_k: v: v.webLocation) (filterAttrs (_k: v: v.webHost == host) cfg.domains);
> +      httpsOpts = optionalAttrs cfg.web.https { forceSSL = mkDefault true; enableACME = mkDefault true; };
> +    in
> +    genAttrs vHosts (host: {
> +      locations = genAttrs (hostLocations host) (loc: {
> +        extraConfig = ''
> +          include ${pkgs.nginx}/conf/fastcgi_params;

Should probably be `config.services.nginx.package` instead
