From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tedicross: init at 0.8.7
Date: Sun, 14 Apr 2019 02:38:55 +0000
Message-ID: <58096.rc275138490@nixpkgs.nixlore.dev>
In-Reply-To: <58096.patch.d3423dd5c225@nixpkgs.nixlore.dev>
References: <58096@nixpkgs.nixlore.dev> <58096.patch.d3423dd5c225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58096#discussion_r275138490
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tedicross.nix b/nixos/modules/services/networking/tedicross.nix
> @@ -0,0 +1,142 @@
> [...]
> +    systemd.services.tedicross = {
> +      description = "TediCross Telegram-Discord bridge service";
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      preStart = ''
> +        mkdir -p '${cfg.dataDir}'
> +        chmod 750 -R '${cfg.dataDir}'

The default user doesn't have permission to execute either `mkdir` or `chmod` on `cfg.dataDir`.
