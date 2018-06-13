From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: add custom options
Date: Wed, 13 Jun 2018 19:04:07 +0000
Message-ID: <41792.rc195201186@nixpkgs.nixlore.dev>
In-Reply-To: <41792.rc195117406@nixpkgs.nixlore.dev>
References: <41792@nixpkgs.nixlore.dev> <41792.rc195117406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41792#discussion_r195201186
X-GitHub-Login: Izorkin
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

Me tested to local VM - the configuration is generated normally
