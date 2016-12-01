From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 21:39:34 +0000
Message-ID: <19529.rc90543126@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90368851@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90368851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90543126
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

btw, why not have composable services? For example, in nova service or other service, you requires some other services which might be on the other hosts (in the future, as you mentioned). I think this will be hard to refactor as you will need to introduce breaking changes. So if somebody starts using it, it will break for him.

Maybe better approach would be to leave simple services as they are, nova as nova, glances as glances, rabbit as rabbit, mysql as mysql and have a top level nixos service, let's say "openstack-single-node-master" or "openstack-single-node-compute", those services could configure all other simple services and even add required systemd dependencies for them. It will be easier to understand how stuff is connected, how it works, easier to maintain without breaking stuff. What do you think?
