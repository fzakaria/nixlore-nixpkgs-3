From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 12 Jul 2020 16:37:52 +0000
Message-ID: <87369.rc453337655@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc451090800@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc451090800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r453337655
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urserver.nix b/nixos/modules/services/x11/urserver.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    usedTCPPorts = mkOption {
> +      type = types.listOf types.port;
> +      default = [ 9510 9512 ];
> +      description = ''
> +        TCP ports that are used by urserver.
> +        By default port 9510 is used for the web server.
> +        By default port 9512 is used for WiFi connections.

Looking at https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md#default-values and the example below it seems desirable that the default firewall ports are opened when the service is enabled?
I'm pushing a very minimal service implementation now. The proposed `settings` bit is still just a proposal, right? It didn't seem to work for me.
