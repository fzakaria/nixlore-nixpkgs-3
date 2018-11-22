From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Thu, 22 Nov 2018 09:55:42 +0000
Message-ID: <49866.rc235662329@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc232177912@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc232177912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r235662329
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -157,6 +159,22 @@ in
> [...]
> +        description = ''
> +          Path to mime types used by radosgw.
> +        '';
> +      };
> +    };
> +
> +    extraConfig = mkOption {
> +      type = with types; attrsOf str;

I've added an example to the global extraConfig, additionally, as lejonet mentioned, there's one for the OSD section. I see that it might be unintuitive for users, but in return you get a bit of syntax checking and programmatic ease, which might be useful for some people.
