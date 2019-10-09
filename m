From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo: 2.2.1 -> 2.4.1
Date: Wed, 09 Oct 2019 01:08:51 +0000
Message-ID: <70672.rc332794241@nixpkgs.nixlore.dev>
In-Reply-To: <70672.rc332615124@nixpkgs.nixlore.dev>
References: <70672@nixpkgs.nixlore.dev> <70672.rc332615124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70672#discussion_r332794241
X-GitHub-Login: groodt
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

I can keep the other 2 binaries, but they are really only useful inside a Kubernetes Operator context when the full argo system is installed on a cluster.

The `argo` CLI is what I think is more relevant to users. It's more like a `argoctl`, but such a project does not exist.

I'm happy to add back the rest of the binaries if you prefer? Or I can add them back if somebody asks for them in the community?
