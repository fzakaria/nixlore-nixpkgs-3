From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: build from source
Date: Tue, 09 Oct 2018 07:24:42 +0000
Message-ID: <48092.rc223584869@nixpkgs.nixlore.dev>
In-Reply-To: <48092.rc223577687@nixpkgs.nixlore.dev>
References: <48092@nixpkgs.nixlore.dev> <48092.rc223577687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48092#discussion_r223584869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -1,39 +1,39 @@
> [...]
> +  goPackagePath = "k8s.io/helm";
> +  subPackages = [ "cmd/helm" "cmd/tiller" "cmd/rudder" ];
> +
> +  goDeps = ./deps.nix;
>  
> -  buildInputs = [ ];
> +  # this is to get buildGoPackage to output to the standard $out folder
> +  outputs = [ "out" ];

`$out` used to contain go source code. I think we are no longer doing this. but changing the defaults should be something we should do treewide.
