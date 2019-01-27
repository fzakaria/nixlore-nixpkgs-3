From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sks: Add option to configure database settings
Date: Sun, 27 Jan 2019 20:51:24 +0000
Message-ID: <54726.rc251254722@nixpkgs.nixlore.dev>
In-Reply-To: <54726.rc251254319@nixpkgs.nixlore.dev>
References: <54726@nixpkgs.nixlore.dev> <54726.rc251254319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54726#discussion_r251254722
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
> @@ -99,6 +116,11 @@ in {
>            ${lib.optionalString (cfg.webroot != null)
>              "ln -sfT \"${cfg.webroot}\" web"}
>            mkdir -p dump
> +          ${lib.optionalString (cfg.extraDbConfig != "")
> +            ''
> +              ln -sfT ${dbConfig} KDB/DB_CONFIG
> +              ln -sfT ${dbConfig} PTree/DB_CONFIG
> +            ''}

What this does is that if you don't set the extraDbConfig option, it changes nothing at all. And if you set it you'll get a symlink in each place to the config you defined.

This was to not break existing installs.

But maybe it's worth setting something by default, like all the time?
