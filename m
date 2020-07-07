From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Tue, 07 Jul 2020 19:23:33 +0000
Message-ID: <87369.rc451090800@nixpkgs.nixlore.dev>
In-Reply-To: <87369.patch.05f74fb5d57b@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.patch.05f74fb5d57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r451090800
X-GitHub-Login: doronbehar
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

It might be sufficient to deal with the firewall reminder, with an additional line here saying that ports should be opened in order for the service to be exposed.
