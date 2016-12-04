From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxcfs: init at 2.0.4
Date: Sun, 04 Dec 2016 10:31:57 +0000
Message-ID: <20858.rc90774581@nixpkgs.nixlore.dev>
In-Reply-To: <20858.rc90769035@nixpkgs.nixlore.dev>
References: <20858@nixpkgs.nixlore.dev> <20858.rc90769035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20858#discussion_r90774581
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxcfs.nix b/nixos/modules/virtualisation/lxcfs.nix
> @@ -0,0 +1,49 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          This enables LXCFS, a FUSE filesystem for LXC.
> +          To use lxcfs in include the following configuration in your
> +          container configuration:
> +          `
> +            lxc.include = ${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf

Good point. It was working for me, because I actually used something like:

```
 virtualisation.lxc.defaultConfig = "lxc.include = ${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf";
```

I changed this in documentation for the moment.
Rather then using indirections via /run/current-system, I currently let nix generate my container configuration/systemd services. I think this is nicer in general and could be adapted for nixos.
