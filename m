From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Tue, 14 Aug 2018 01:29:33 +0000
Message-ID: <44923.rc209806599@nixpkgs.nixlore.dev>
In-Reply-To: <44923.rc209674969@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.rc209674969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r209806599
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
> +      };
> +
> +      Influence = mkOption {
> +        type = nullOr int;
> +        default = null;
> +        description = ''
> +          Influence will be used order cooling devices. First cooling device will be
> +          used, which has highest influence.

From what I understand this isn't _just_ an ordering, it's also used as a weight/ratio. I believe the idea is that the relative influence weight of a cooling option affects how aggressively it's used.

Maybe I can improve the description to capture this 🤔
