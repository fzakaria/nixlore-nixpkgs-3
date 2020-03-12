From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Thu, 12 Mar 2020 18:12:29 +0000
Message-ID: <80931.rc391804296@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc391787000@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc391787000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391804296
X-GitHub-Login: jtojnar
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

Symlinks just have the permissions of target on Linux. If you change the mode, it will have to be copied.
