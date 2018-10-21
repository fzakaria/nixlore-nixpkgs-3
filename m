From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Sun, 21 Oct 2018 13:28:47 +0000
Message-ID: <48049.rc226863015@nixpkgs.nixlore.dev>
In-Reply-To: <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r226863015
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -0,0 +1,89 @@
> [...]
> +      example = "webmail";
> +      description = "Sub-domain to use which is the name of the nginx vhost";
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.str;
> +      default = ''
> +        <?php

how about using `types.lines` rather than `types.str`? When you need to override a configuration parameter you'd currently have to copy the entire configuration into your nix expression.

Then you could do something like this in the `config` block:
``` nix
{
  environment.etc."roundcube/config.inc.php".text = ''
    <?php
    ${cfg.extraConfig}
  '';
}
```
