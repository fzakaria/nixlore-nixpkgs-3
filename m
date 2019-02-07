From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove cloud-init from the Openstack image configuration
Date: Thu, 07 Feb 2019 22:00:39 +0000
Message-ID: <54800.rc254885277@nixpkgs.nixlore.dev>
In-Reply-To: <54800.patch.ff310146870a@nixpkgs.nixlore.dev>
References: <54800@nixpkgs.nixlore.dev> <54800.patch.ff310146870a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54800#discussion_r254885277
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
> @@ -0,0 +1,61 @@
> [...]
> +          $startCommand .= " \$QEMU_OPTS";
> +
> +          my $machine = createMachine({ startCommand => $startCommand });
> +
> +          ${script}
> +        '';
> +    };
> +

even though it already was here, but could you import the snakeoil keys from `nixos/tests/ssh-keys.nix`?
