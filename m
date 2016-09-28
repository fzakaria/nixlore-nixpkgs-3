From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 06:37:20 +0000
Message-ID: <19023.rc80850977@nixpkgs.nixlore.dev>
In-Reply-To: <19023.r1875043@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.r1875043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80850977
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/calico/node.nix b/pkgs/applications/networking/cluster/calico/node.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  phases = ["unpackPhase" "installPhase"];
> +
> +  installPhase = with pythonPackages; ''
> +    mkdir -p $out/bin $out/libexec/calico-containers
> +    cp -R calico_node calicoctl $out/libexec/calico-containers
> +
> +    makeWrapper $out/libexec/calico-containers/calicoctl/calicoctl.py $out/bin/calicoctl \

wrapPythonPrograms?
