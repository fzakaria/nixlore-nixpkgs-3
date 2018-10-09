From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: build from source
Date: Tue, 09 Oct 2018 08:26:22 +0000
Message-ID: <48092.rc223602376@nixpkgs.nixlore.dev>
In-Reply-To: <48092.rc223578471@nixpkgs.nixlore.dev>
References: <48092@nixpkgs.nixlore.dev> <48092.rc223578471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48092#discussion_r223602376
X-GitHub-Login: edude03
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

OK, it seems to build so I guess it's fine. Not sure what those flags do so I can't verify that it works though.
