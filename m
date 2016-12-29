From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init at liberty version
Date: Thu, 29 Dec 2016 17:28:41 +0000
Message-ID: <21447.rc94159592@nixpkgs.nixlore.dev>
In-Reply-To: <21447.rc94142293@nixpkgs.nixlore.dev>
References: <21447@nixpkgs.nixlore.dev> <21447.rc94142293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21447#discussion_r94159592
X-GitHub-Login: nlewo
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

Openstack uses three kind of API endpoints (public, internal, admin) which have different policies. For instance, on the public endpoint, even if you have the admin credentials, you would not be able to create a user account.

I think this means Glance doens't require internal or admin privileges to work. 
This has not to be accessible from Internet.

I'll mention Keystone in the description.
