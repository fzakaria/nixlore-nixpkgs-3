From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform: Wrap PATH of propagatedBuildInputs
Date: Mon, 26 Mar 2018 15:36:09 +0000
Message-ID: <37861.rc177136170@nixpkgs.nixlore.dev>
In-Reply-To: <37861.patch.b1756e5baa64@nixpkgs.nixlore.dev>
References: <37861@nixpkgs.nixlore.dev> <37861.patch.b1756e5baa64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37861#discussion_r177136170
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -64,7 +70,8 @@ let
>                buildCommand = ''
>                  mkdir -p $out/bin/
>                  makeWrapper "${terraform.bin}/bin/terraform" "$out/bin/terraform" \
> -                  --set NIX_TERRAFORM_PLUGIN_DIR "${buildEnv { name = "tf-plugin-env"; paths = actualPlugins; }}/bin"
> +                  --set NIX_TERRAFORM_PLUGIN_DIR "${buildEnv { name = "tf-plugin-env"; paths = actualPlugins; }}/bin" \
> +                  --prefix PATH : "${lib.makeBinPath wrapperInputs}"

I have not tested this, but this looks like a nice alternative to my hack.
