From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: init at 1.4.2
Date: Thu, 13 Feb 2020 17:12:15 +0000
Message-ID: <79846.rc379000334@nixpkgs.nixlore.dev>
In-Reply-To: <79846.patch.6d9abce2a8e6@nixpkgs.nixlore.dev>
References: <79846@nixpkgs.nixlore.dev> <79846.patch.6d9abce2a8e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79846#discussion_r379000334
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  modSha256 = "1qivg7yy7ymmgkrvl365x29d8jnsphbz18j1ykgwwysyw3n4jkdg";
> +
> +  nativeBuildInputs = [ packr ];
> +
> +  patches = [ ./use-go-module.patch ];
> + 
> +  preBuild = ''
> +    # run packr to embed assets

It's better to have comments in Nix rather than shell scripts. Changing a comment embedded in a shell script will require a rebuild of the package.
