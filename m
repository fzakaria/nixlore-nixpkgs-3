From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Mon, 05 Dec 2016 08:24:07 +0000
Message-ID: <20905.rc90818524@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc90788622@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc90788622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90818524
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +    systemd.services.keystone-all = {
> +        description = "OpenStack Keystone Daemon";
> +        after = [ (optionalString (cfg.database.host == "localhost") "mysql.service") "network.target"];
> +        requires = [ (optionalString (cfg.database.host == "localhost") "mysql.service") ];
> +        path = [ cfg.package pkgs.mysql pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
> +        wantedBy = [ "multi-user.target" ];
> +        preStart = ''
> +          mkdir -m 755 -p /var/lib/keystone

This could be addressed later without any breaking changes I think.
