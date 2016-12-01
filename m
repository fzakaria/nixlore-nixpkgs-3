From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 01:59:22 +0000
Message-ID: <19529.rc90370313@nixpkgs.nixlore.dev>
In-Reply-To: <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90370313
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
> @@ -0,0 +1,369 @@
> [...]
> +      path = [ package_set pkgs.mysql pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        mkdir -p /var/lock/neutron /var/lib/neutron
> +        chown neutron:neutron /var/lock/neutron/ /var/lib/neutron
> +
> +        # TODO: move out of here
> +        mysql -u root -N -e "create database neutron;" || true

probably some dbHost value not propagated here
