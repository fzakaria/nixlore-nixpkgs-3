From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Fri, 12 Jul 2019 17:50:09 +0000
Message-ID: <64669.rc303085538@nixpkgs.nixlore.dev>
In-Reply-To: <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
References: <64669@nixpkgs.nixlore.dev> <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669#discussion_r303085538
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sortmerna/default.nix b/pkgs/applications/science/biology/sortmerna/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "0ghqjn70sahan7g1adl01r9gkk59q8jams837pbkcb4x7jf8yqkk";
> +  };
> +
> +  buildInputs = [ zlib ];
> +
> +  # The `make install` command shipped with the package installs header files,
> +  # which are not necessary:
> +  installPhase = ''

I think it would be cleaner to just use the default `installPhase` and just remove the headers in `postFixup`?
