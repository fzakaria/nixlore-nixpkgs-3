From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init at liberty version
Date: Thu, 29 Dec 2016 14:43:34 +0000
Message-ID: <21447.rc94142293@nixpkgs.nixlore.dev>
In-Reply-To: <21447.patch.49efa083c780@nixpkgs.nixlore.dev>
References: <21447@nixpkgs.nixlore.dev> <21447.patch.49efa083c780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21447#discussion_r94142293
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack/glance.nix b/nixos/modules/virtualisation/openstack/glance.nix
> @@ -0,0 +1,249 @@
> [...]
> +      '';
> +    };
> +
> +    authUrl = mkOption {
> +      type = types.str;
> +      default = http://localhost:5000;
> +      description = ''
> +        Complete public Identity API endpoint. Note this is unversionned.

If this should point to keystone maybe worth to mention it. What public means here? Must be accessible from the internet? (why?)
