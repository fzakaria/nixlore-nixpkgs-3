From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 14:31:18 +0000
Message-ID: <19023.rc80930337@nixpkgs.nixlore.dev>
In-Reply-To: <19023.rc80855132@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.rc80855132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80930337
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/calico/cni.nix b/pkgs/applications/networking/cluster/calico/cni.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  outputs = ["out" "bin" "plugins"];
> +
> +  goPackagePath = "github.com/calico-cni";
> +  goDeps = ./deps.json;
> +
> +  # Remove vendor folders
> +  preBuild = ''find go/src -type d -name 'vendor' -prune -exec rm -r {} \;'';

I do, except for dependencies. There were build issues with vendored packages of dependencies, because of different versions in vendor packages in root and in dependencies.
