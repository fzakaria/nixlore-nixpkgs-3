From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Thu, 12 Mar 2020 17:43:17 +0000
Message-ID: <80931.rc391787842@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc391787000@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc391787000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391787842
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

You mean the 644 file permission? It is the file mode by default for this file.
