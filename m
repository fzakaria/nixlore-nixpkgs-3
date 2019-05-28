From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mlmmj: use appropriate postfix options
Date: Tue, 28 May 2019 14:43:46 +0000
Message-ID: <62159.rc288142628@nixpkgs.nixlore.dev>
In-Reply-To: <62159.patch.b8450086022d@nixpkgs.nixlore.dev>
References: <62159@nixpkgs.nixlore.dev> <62159.patch.b8450086022d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62159#discussion_r288142628
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mlmmj.nix b/nixos/modules/services/mail/mlmmj.nix
> @@ -131,10 +143,8 @@ in
> [...]
>            ${pkgs.coreutils}/bin/chown -R ${cfg.user}:${cfg.group} ${spoolDir}
>            ${concatMapLines (createList cfg.listDomain) cfg.mailLists}
> -          echo "${concatMapLines (virtual cfg.listDomain) cfg.mailLists}" > ${stateDir}/virtuals
> -          echo "${concatMapLines (transport cfg.listDomain) cfg.mailLists}" > ${stateDir}/transports
> -          ${pkgs.postfix}/bin/postmap ${stateDir}/virtuals
> -          ${pkgs.postfix}/bin/postmap ${stateDir}/transports
> +          ${pkgs.postfix}/bin/postmap /etc/postfix/virtual
> +          ${pkgs.postfix}/bin/postmap /etc/postfix/transport

Not sure if this is needed anymore
