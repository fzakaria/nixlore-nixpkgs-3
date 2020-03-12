From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Thu, 12 Mar 2020 18:12:42 +0000
Message-ID: <80931.rc391804431@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc391787000@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc391787000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391804431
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

See also https://github.com/NixOS/nixpkgs/blob/37b590dc453242638f8a04221e906c4a72a1213c/nixos/modules/system/etc/etc.nix#L82-L91
