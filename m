From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Mon, 29 Jul 2019 17:08:32 +0000
Message-ID: <65397.rc308339153@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc308256131@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc308256131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308339153
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,536 @@
> [...]
> +    ${optionalString cfg.web.enable ''
> +      static_content_path ${dataDir}/static_content
> +      css_path            ${dataDir}/static_content/css
> +      pictures_path       ${dataDir}/static_content/pictures
> +      mhonarc             ${pkgs.perlPackages.MHonArc}/bin/mhonarc
> +    ''}
> +
> +    ${cfg.extraConfig}

Hmm, the config file format *seems* to be lines of `[key][whitespace][value]`, perhaps we could simply declare `settings` as `types.attrsOf types.str`. I wonder if this is good idea.
