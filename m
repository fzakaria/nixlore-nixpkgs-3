From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumatools: init at 1.0.34
Date: Fri, 29 Mar 2019 13:10:58 +0000
Message-ID: <58534.rc270401164@nixpkgs.nixlore.dev>
In-Reply-To: <58534.patch.90b4796c6079@nixpkgs.nixlore.dev>
References: <58534@nixpkgs.nixlore.dev> <58534.patch.90b4796c6079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58534#discussion_r270401164
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sumatools/default.nix b/pkgs/applications/science/biology/sumatools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +        sha256 = "0sc61db2zmffs1gzcjyd71jl9qg8ihwk0mk7yvis2mimgw7jk6qd";
> +       };
> +      buildInputs = [ sumalibs ];
> +      makeFlags = ''
> +        LIBSUMA=${sumalibs}/lib/libsuma.a
> +        LIBSUMAPATH=-L${sumalibs}
> +        PREFIX=$(out)
> +      '';

`makeFlags` should be a list of strings, not a single string.
