From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Fri, 09 Nov 2018 17:20:15 +0000
Message-ID: <49866.rc232329583@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc232177912@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc232177912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r232329583
X-GitHub-Login: lejonet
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

This is left over from me, there is an example for the OSD daemon, that probably should be done for each daemon type to not require people to actually know that (they might setup the OSDs differently or not with this module for example)
