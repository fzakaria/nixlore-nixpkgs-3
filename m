From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 01:45:21 +0000
Message-ID: <19529.rc90368851@nixpkgs.nixlore.dev>
In-Reply-To: <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90368851
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
> @@ -0,0 +1,199 @@
> [...]
> +    enableSingleNode = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        This option enables Glance as a single-machine installation.
> +        That is, all of Glance's components are enabled on this
> +        machine. This is useful for evaluating and experimenting with
> +        Glance.

By reading module options I have no idea what are other components and how to enable them in non single mode. Would be nice to learn this here. 

There is also another approach (I think kubernetes service is using that). You can specify the node "role" and services are enabled on the node based on selected role (rather than having few "enable" attributes, you can have a list of features attribute) - just a suggestion to consider.
