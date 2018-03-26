From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-libvirt: init at 0.3
Date: Mon, 26 Mar 2018 10:32:49 +0000
Message-ID: <37852.rc177045184@nixpkgs.nixlore.dev>
In-Reply-To: <37852.patch.ebcf2d349a49@nixpkgs.nixlore.dev>
References: <37852@nixpkgs.nixlore.dev> <37852.patch.ebcf2d349a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37852#discussion_r177045184
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-provider-libvirt/default.nix b/pkgs/applications/networking/cluster/terraform-provider-libvirt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +
> +  # FIXME It needs mkisofs from cdrtools.
> +  # However it needs to be in the PATH of terraform and not just terraform-provider-libvirt
> +  # Ideally terraform's plugin wrapper would pick downstream dependencies up
> +  propagatedUserEnvPkgs = [ cdrtools ];
> +  propagatedBuildInputs = [ cdrtools ];

cc @zimbatm it would be desirable in future to add a mechanism to `terraform.withPlugins` to provide this functionality.
