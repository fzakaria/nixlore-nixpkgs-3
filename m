From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znc: open firewall with configured port
Date: Sun, 10 Sep 2017 07:40:27 +0000
Message-ID: <29171.rc137942989@nixpkgs.nixlore.dev>
In-Reply-To: <29171.patch.c7dd5e146bd6@nixpkgs.nixlore.dev>
References: <29171@nixpkgs.nixlore.dev> <29171.patch.c7dd5e146bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29171#discussion_r137942989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
> @@ -350,6 +350,8 @@ in
>  
>    config = mkIf cfg.enable {
>  
> +    networking.firewall.allowedTCPPorts = [ cfg.port ];

Currently we have do not open ports automatically by convention just if the server is enabled.
Users might want to use the service, but restrict the port only for specific source ips / network interfaces or don't expose it at all. The only port we open by default is ssh.
Some services have therefor an additional property called `openPorts` or `openFirewall` in the service itself to open ports explicitly.
