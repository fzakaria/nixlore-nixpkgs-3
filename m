From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove cloud-init from the Openstack image configuration
Date: Wed, 06 Feb 2019 00:19:10 +0000
Message-ID: <54800.rc254099106@nixpkgs.nixlore.dev>
In-Reply-To: <54800.patch.933da6de9110@nixpkgs.nixlore.dev>
References: <54800@nixpkgs.nixlore.dev> <54800.patch.933da6de9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54800#discussion_r254099106
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
> @@ -0,0 +1,72 @@
> [...]
> +            wget --retry-connrefused -O "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
> +          fi
> +
> +          if ! [ -e "$metaDir/user-data" ]; then
> +            wget --retry-connrefused -O "$metaDir/user-data" http://169.254.169.254/1.0/user-data && chmod 600 "$metaDir/user-data"
> +          fi
> +
> +          if ! [ -e "$metaDir/hostname" ]; then

this should be optional, like in `nixos/modules/virtualisation/ec2-data.nix`
