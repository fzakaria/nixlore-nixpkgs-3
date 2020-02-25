From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 17:11:30 +0000
Message-ID: <80931.rc384008760@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383989798@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383989798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r384008760
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cache-size ${toString cfg.cacheSize}
> +    ${cfg.servers}
> +    ${cfg.extraConfig}
> +  '';
> +in {
> +  options.services.smartdns = {
> +    enable = mkEnableOption "SmartDNS DNS server";
> +    servers = mkOption {

It doesn’t differ from writing under servers. But else it would only be one option `config` for user to write in. It is also not very great either.
