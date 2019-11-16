From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sat, 16 Nov 2019 13:12:40 +0000
Message-ID: <73496.rc347091049@nixpkgs.nixlore.dev>
In-Reply-To: <73496.patch.3b9162b22fdb@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev> <73496.patch.3b9162b22fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#discussion_r347091049
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -18,41 +18,44 @@ in rec {
> [...]
> -  };
> +    outputs = [ "out" "devdoc" ];
> +
> +    postInstall = ''
> +      pushd doc
> +      make html
> +      mkdir -p "$devdoc"
> +      mv _build/html "$devdoc"

Any suggestion for how the full path should look?
