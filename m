From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: build from source
Date: Tue, 09 Oct 2018 06:54:51 +0000
Message-ID: <48092.rc223578471@nixpkgs.nixlore.dev>
In-Reply-To: <48092.patch.c292638b401d@nixpkgs.nixlore.dev>
References: <48092@nixpkgs.nixlore.dev> <48092.patch.c292638b401d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48092#discussion_r223578471
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -1,39 +1,39 @@
> [...]
> +  goDeps = ./deps.nix;
>  
> -  buildInputs = [ ];
> +  # this is to get buildGoPackage to output to the standard $out folder
> +  outputs = [ "out" ];
>  
> -  propagatedBuildInputs = [ kubectl ];
> +  preBuild = ''

It would better to use the `buildFlagsArray` attribute such as in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/skopeo/default.nix#L33 for instance.
