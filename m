From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Tue, 16 Jul 2019 12:49:22 +0000
Message-ID: <64703.rc303888349@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r303888349
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/chronograf/default.nix b/pkgs/servers/monitoring/chronograf/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  ui = yarn2nix.mkYarnPackage {
> +    name = "chronograf-ui-${version}";
> +    inherit version;
> +
> +    src = "${src}/ui";
> +
> +    packageJSON = ./package.json;
> +    yarnLock = ./yarn.lock;

I think yarn2nix does not work in the mode nixpkgs evaluates.
