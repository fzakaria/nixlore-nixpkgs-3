From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: fix acme folder permissions
Date: Mon, 08 May 2017 18:19:13 +0000
Message-ID: <25617.rc115316992@nixpkgs.nixlore.dev>
In-Reply-To: <25617.patch.6fece3fdb68e@nixpkgs.nixlore.dev>
References: <25617@nixpkgs.nixlore.dev> <25617.patch.6fece3fdb68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25617#discussion_r115316992
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -185,12 +185,15 @@ in
> [...]
> +                    chmod 755 '${cfg.directory}'
>                      if [ ! -d '${cpath}' ]; then
>                        mkdir '${cpath}'
>                      fi
>                      chmod ${rights} '${cpath}'
>                      chown -R '${data.user}:${data.group}' '${cpath}'
> +                    mkdir -p '${data.webroot}'
> +                    chown -R '${data.user}:${data.group}' '${data.webroot}'

Doesn't this result in problems where `user` and `group` were previously intended for `directory`, but now is being used for `webroot`. A previous setup could be broken due to this change.

In addition, intuitively when configuring ACME it would seem `user` and `group`  are intended for ACME itself. With this change nginx needs to have compatible user permissions with ACME, because the permissions for the webroot directory are being altered for ACME. That doesn't seem right?

Maybe create `${data.webroot}/.acme-challenges/` and set the permissions on that directory. At least existing webroot directories won't be altered that way.
