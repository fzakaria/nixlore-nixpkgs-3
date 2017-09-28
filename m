From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nullmailer: fixes and `remotesFile` option
Date: Thu, 28 Sep 2017 19:55:22 +0000
Message-ID: <29890.rc141719844@nixpkgs.nixlore.dev>
In-Reply-To: <29890.rc141578822@nixpkgs.nixlore.dev>
References: <29890@nixpkgs.nixlore.dev> <29890.rc141578822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29890#discussion_r141719844
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
> @@ -194,18 +194,10 @@ with lib;
> [...]
> -                                  else {};
> -        attrs'  = builtins.filter (attr: (! isNull (getval attr)) && (remotesFilter attr)) attrs;
> +        validAttrs = filterAttrs (name: value: value != null) cfg.config;
>        in
> -        (foldl' (as: attr: as // { "nullmailer/${attr}".text = getval attr; }) {} attrs')
> -        // optionalRemotesFileLink;
> +        (foldl' (as: name: as // { "nullmailer/${name}".text = validAttrs.${name}; }) {} (attrNames validAttrs))
> +          // optionalAttrs (cfg.remotesFile != null) { "nullmailer/remotes".source = cfg.remotesFile; };

Yup, everything working.
