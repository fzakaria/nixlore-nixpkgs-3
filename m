From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Thu, 29 Aug 2019 13:00:41 +0000
Message-ID: <60219.rc319056294@nixpkgs.nixlore.dev>
In-Reply-To: <60219.patch.1cf3257a230c@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.patch.1cf3257a230c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r319056294
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -181,7 +160,11 @@ in
>          default = { };
>          type = with types; attrsOf (submodule certOpts);
>          description = ''
> -          Attribute set of certificates to get signed and renewed.
> +          Attribute set of certificates to get signed and renewed. Creates
> +          <literal>acme-''${cert}.{service,timer}</literal> systemd units for
> +          each certificate defined here. Other services can then add
> +          dependencies on the created service file to do something when a

what should they do?

What about
> can add dependencies to those units if they rely on the certificates being present, or trigger restarts of the service if certificates get renewed.
