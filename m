From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo: 2.2.1 -> 2.4.1
Date: Wed, 09 Oct 2019 04:02:34 +0000
Message-ID: <70672.rc332820920@nixpkgs.nixlore.dev>
In-Reply-To: <70672.rc332615124@nixpkgs.nixlore.dev>
References: <70672@nixpkgs.nixlore.dev> <70672.rc332615124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70672#discussion_r332820920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argo/default.nix b/pkgs/applications/networking/cluster/argo/default.nix
> @@ -2,17 +2,18 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0x3aizwbqkg2712021wcq4chmwjhw2df702wbr6zd2a2cdypwb67";
> +    sha256 = "0idg0a21c0sq19202fybdwdypn6196qc7pyr9rrj3m08xq8vr6xm";
>    };
>  
>    goDeps = ./deps.nix;
>    goPackagePath = "github.com/argoproj/argo";
> +  subPackages = [ "cmd/argo" ];

another option would be to add a `argoFull` where they are available. But if the closure saving is minimal I'm okay with them being added back.
