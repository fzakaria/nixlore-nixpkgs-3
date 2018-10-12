From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: More flexible module, cleanups
Date: Fri, 12 Oct 2018 19:05:52 +0000
Message-ID: <45470.rc224887255@nixpkgs.nixlore.dev>
In-Reply-To: <45470.rc212082412@nixpkgs.nixlore.dev>
References: <45470@nixpkgs.nixlore.dev> <45470.rc212082412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45470#discussion_r224887255
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall listenerPorts;
> +
> +    systemd.services.znc = {
> +      description = "ZNC Server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      serviceConfig = {

To avoid disconnecting.
