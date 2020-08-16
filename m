From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.genspio: init at 0.0.2 with dependencies
Date: Sun, 16 Aug 2020 09:29:14 +0000
Message-ID: <74820.rc471089232@nixpkgs.nixlore.dev>
In-Reply-To: <74820.patch.78c705feca91@nixpkgs.nixlore.dev>
References: <74820@nixpkgs.nixlore.dev> <74820.patch.78c705feca91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74820#discussion_r471089232
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/genspio/default.nix b/pkgs/development/ocaml-modules/genspio/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = [ nonstd sosa ];
> +
> +  configurePhase = ''
> +    ocaml please.mlt configure
> +  '';
> +  buildPhase = ''
> +    dune build -p genspio
> +  '';

This looks like the default value for `buildPhase`: I guess it can be removed.
