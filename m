From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Thu, 30 Aug 2018 04:28:24 +0000
Message-ID: <44842.rc213900552@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc209244847@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc209244847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r213900552
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,103 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.tor = mkIf cfg.tor {
> +      enable = true;
> +      controlPort = 9051;

Was there anything else that concerned you here?
