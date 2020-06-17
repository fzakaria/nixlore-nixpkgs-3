From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextdns: init at 1.7.0
Date: Wed, 17 Jun 2020 00:59:33 +0000
Message-ID: <84073.rc441221980@nixpkgs.nixlore.dev>
In-Reply-To: <84073.patch.81034b583c44@nixpkgs.nixlore.dev>
References: <84073@nixpkgs.nixlore.dev> <84073.patch.81034b583c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84073#discussion_r441221980
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # https://github.com/nextdns/nextdns/blob/628ea509eaaccd27adb66337db03e5b56f6f38a8/host/service/systemd/service.go
> +  config = mkIf cfg.enable {
> +    systemd.services.nextdns = {
> +      description = "NextDNS DNS/53 to DoH Proxy";
> +      serviceConfig = {
> +        StartLimitInterval = 5;
> +        StartLimitBurst = 10;
> +        Environment = "SERVICE_RUN_MODE=1";

To override, we probably want to use `systemd.services.nextdns.environment.SERVICE_RUN_MODE = 1` here.
