From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 21:33:58 +0000
Message-ID: <19529.rc90542202@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90368851@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90368851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90542202
X-GitHub-Login: nlewo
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

In fact, we are currently only support single node. I think we could address multinode setup in future PR.
I update the description to be more explicit about this limitation
