From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Sat, 09 Dec 2017 13:02:19 +0000
Message-ID: <31327.rc155922118@nixpkgs.nixlore.dev>
In-Reply-To: <31327.rc149453932@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.rc149453932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r155922118
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
> @@ -2,40 +2,56 @@
> [...]
> +
> +
> +  # Some packages use the style
> +  # opts = -i ../../path/to/package
> +  # rather than the declarative pkgs attribute so we have to rewrite the path.
> +  postPatch = ''
> +    sed -i *.ipkg -e "/^opts/ s|-i \\.\\./|-i ${idris-with-packages}/libs/|g"
> +    cat *.ipkg

No, this is necessary to build the base packages.
