From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 21:36:12 +0000
Message-ID: <19529.rc90542550@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90369853@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90369853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90542550
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
> @@ -0,0 +1,369 @@
> [...]
> +      default = "METADATA_SECRET";
> +      description = "Shared secret to sign instance-id request";
> +      example = "METADATA_SECRET";
> +    };
> +
> +    publicInterface = mkOption {
> +      default = "eth0";
> +      description = "The pysical interface name used by the linuxbridge agent";

This interface is added to the bridge created for an network which is 'bound' to an external one. I update the documentation to provide some help about this.
