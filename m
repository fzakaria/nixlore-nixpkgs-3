From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envdir: init at 1.0.0
Date: Fri, 12 Oct 2018 08:01:39 +0000
Message-ID: <48097.rc224701406@nixpkgs.nixlore.dev>
In-Reply-To: <48097.patch.7a65f2c43dc3@nixpkgs.nixlore.dev>
References: <48097@nixpkgs.nixlore.dev> <48097.patch.7a65f2c43dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48097#discussion_r224701406
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/envdir-go/default.nix b/pkgs/tools/misc/envdir-go/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "envdir";
> +    sha256 = "1wdlblj127skgynf9amk7waabc3abbyxys9dvyc6c72zpcpdy5nc";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  preBuild = ''
> +   # TODO: is there a way to get the commit ref so we can set main.buildCommit?

No, the release tarball does not contain the ref. It would be helpful to open an issue to the upstream author to actually set the `COMMIT` in `Makefile` to the corresponding ref when generating the release tarball.
