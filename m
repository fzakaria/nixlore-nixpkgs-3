From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fail2ban: 0.10.5 -> 0.11.1
Date: Mon, 02 Dec 2019 07:02:40 +0000
Message-ID: <67931.rc352442823@nixpkgs.nixlore.dev>
In-Reply-To: <67931.patch.96e2669114ce@nixpkgs.nixlore.dev>
References: <67931@nixpkgs.nixlore.dev> <67931.patch.96e2669114ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67931#discussion_r352442823
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -65,88 +132,88 @@ in
> [...]
> -            PrivateTmp = "true";
> -            RuntimeDirectory = "fail2ban";
> -            CapabilityBoundingSet = "CAP_DAC_READ_SEARCH CAP_NET_ADMIN CAP_NET_RAW";
> -          };
> +      unitConfig.Documentation = "man:fail2ban(1)";
> +
> +      serviceConfig = {
> +        Type = "forking";

[The upstream config](https://github.com/fail2ban/fail2ban/blob/0.11/files/fail2ban.service.in) has `Type="simple"` and uses `fail2ban-server` to start.
