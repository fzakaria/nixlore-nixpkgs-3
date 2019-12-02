From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fail2ban: 0.10.5 -> 0.11.1
Date: Mon, 02 Dec 2019 06:59:26 +0000
Message-ID: <67931.rc352442046@nixpkgs.nixlore.dev>
In-Reply-To: <67931.patch.96e2669114ce@nixpkgs.nixlore.dev>
References: <67931@nixpkgs.nixlore.dev> <67931.patch.96e2669114ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67931#discussion_r352442046
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -31,21 +31,88 @@ in
> [...]
> +        type = types.bool;
> +        description = ''
> +          Allows to use database for searching of previously banned ip's to increase
> +          a default ban time using special formula, default it is banTime * 1, 2, 4, 8, 16, 32...
> +        '';
> +      };
> +
> +      bantime-increment-config = mkOption {

If these are all the options, it would be nicer to make this an option set. This would feel more natural with the documentation.
