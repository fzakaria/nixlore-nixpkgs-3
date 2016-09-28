From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 07:17:57 +0000
Message-ID: <19023.rc80855132@nixpkgs.nixlore.dev>
In-Reply-To: <19023@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80855132
X-GitHub-Login: kamilchm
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

Why don't use vendored packages?
