From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.genspio: init at 0.0.2 with dependencies
Date: Sat, 15 Aug 2020 14:07:27 +0000
Message-ID: <74820.rc470994046@nixpkgs.nixlore.dev>
In-Reply-To: <74820.patch.78c705feca91@nixpkgs.nixlore.dev>
References: <74820@nixpkgs.nixlore.dev> <74820.patch.78c705feca91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74820#discussion_r470994046
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/genspio/default.nix b/pkgs/development/ocaml-modules/genspio/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "${pname}.${version}";
> +    sha256 = "0cp6p1f713sfv4p2r03bzvjvakzn4ili7hf3a952b3w1k39hv37x";
> +  };
> +
> +  propagatedBuildInputs = [ nonstd sosa ];
> +
> +  buildPhase = ''
> +    ocaml please.mlt configure

You may move this to `configurePhase`.
