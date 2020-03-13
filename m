From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Fri, 13 Mar 2020 00:23:55 +0000
Message-ID: <80931.rc391971095@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc391787000@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc391787000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391971095
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ pkgs.smartdns ];
> +    systemd.services.smartdns.wantedBy = [ "multi-user.target" ];
> +    services.smartdns.settings.bind = mkDefault ":${toString cfg.bindPort}";
> +    environment.etc."smartdns/smartdns.conf".source = confFile;
> +    environment.etc."default/smartdns" = {
> +      mode = "0644";

It is not required to be copied. I have removed the specification of mode.
