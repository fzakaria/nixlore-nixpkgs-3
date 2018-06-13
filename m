From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: add custom options
Date: Wed, 13 Jun 2018 14:59:43 +0000
Message-ID: <41792.rc195117406@nixpkgs.nixlore.dev>
In-Reply-To: <41792.patch.5b6120a2cd6a@nixpkgs.nixlore.dev>
References: <41792@nixpkgs.nixlore.dev> <41792.patch.5b6120a2cd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41792#discussion_r195117406
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -422,15 +480,11 @@ in
> [...]
> -        ''}
> -
> -        ${if cfg.forwardX11 then ''
> -          X11Forwarding yes
> -        '' else ''
> -          X11Forwarding no
> -        ''}
> +        ${if cfg.forwardX11

You are now just deleting newlines, which might mean the subsequent configuration is concatenated resulting in invalid configuration (didn't check, but that's why I believe it was done like that).
