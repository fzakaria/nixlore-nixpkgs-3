From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo: init at 2.2.1
Date: Sun, 27 Jan 2019 11:53:06 +0000
Message-ID: <54601.rc251232702@nixpkgs.nixlore.dev>
In-Reply-To: <54601.patch.acb9168aa7b0@nixpkgs.nixlore.dev>
References: <54601@nixpkgs.nixlore.dev> <54601.patch.acb9168aa7b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54601#discussion_r251232702
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argo/default.nix b/pkgs/applications/networking/cluster/argo/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0x3aizwbqkg2712021wcq4chmwjhw2df702wbr6zd2a2cdypwb67";
> +  };
> +
> +  goDeps = ./deps.nix;
> +  goPackagePath = "github.com/argoproj/argo";
> +
> +  meta = {

Most packages will do `with lib;` here so that they don’t have to repeat `lib` in this section.

Up to you, but thought I’d mention. :)
