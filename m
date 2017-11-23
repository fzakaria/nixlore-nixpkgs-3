From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeronet: init at 0.6.0
Date: Thu, 23 Nov 2017 11:37:37 +0000
Message-ID: <31910.rc152779194@nixpkgs.nixlore.dev>
In-Reply-To: <31910.rc152777939@nixpkgs.nixlore.dev>
References: <31910@nixpkgs.nixlore.dev> <31910.rc152777939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910#discussion_r152779194
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,527 @@
> [...]
> +  ifNotNull = opt: s: if !isNull opt then s else "";
> +
> +  configFile = builtins.toFile "zeronet.conf" ''
> +    [global]
> +    data_dir = ${cfg.dataDir}
> +    log_dir = ${cfg.logDir}
> +  ''
> +  + (ifNotNull cfg.uiIP

Removed some, feel free to suggest more... I will provide descriptions for the rest then.
