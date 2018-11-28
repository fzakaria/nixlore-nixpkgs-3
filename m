From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 28 Nov 2018 14:48:17 +0000
Message-ID: <48049.rc237113469@nixpkgs.nixlore.dev>
In-Reply-To: <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r237113469
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -0,0 +1,146 @@
> [...]
> +      };
> +    };
> +
> +    plugins = mkOption {
> +      type = types.listOf types.str;
> +      default = [];
> +      description = ''
> +        List of roundcube plugins to enable.

```suggestion
        List of roundcube plugins to enable. Currently, only those directly shipped with Roundcube are supported.
```

This currently seems to only influence the plugin list in `config.inc.php`.

Being able to add external modules can be done in a followup PR, but we should still document that.
