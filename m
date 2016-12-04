From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:47:31 +0000
Message-ID: <20905.rc90788622@nixpkgs.nixlore.dev>
In-Reply-To: <20905.r11303961@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.r11303961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788622
X-GitHub-Login: spinus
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

optionally you could have "work-dir" option as some other modules
