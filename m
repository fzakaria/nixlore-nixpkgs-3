From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: More flexible module, cleanups
Date: Wed, 22 Aug 2018 19:38:23 +0000
Message-ID: <45470.rc212082412@nixpkgs.nixlore.dev>
In-Reply-To: <45470.patch.81c3ae949281@nixpkgs.nixlore.dev>
References: <45470@nixpkgs.nixlore.dev> <45470.patch.81c3ae949281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45470#discussion_r212082412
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

I wonder if this should have `restartIfChanged = false`
