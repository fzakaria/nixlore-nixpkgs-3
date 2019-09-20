From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPAdes: init at 3.13.1
Date: Fri, 20 Sep 2019 07:49:39 +0000
Message-ID: <63082.rc326509141@nixpkgs.nixlore.dev>
In-Reply-To: <63082.rc319728792@nixpkgs.nixlore.dev>
References: <63082@nixpkgs.nixlore.dev> <63082.rc319728792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63082#discussion_r326509141
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spades/default.nix b/pkgs/applications/science/biology/spades/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ zlib bzip2 ];
> +
> +  doCheck = true;
> +
> +  postUnpack = ''
> +    sourceRoot=''${sourceRoot}/src

Like that?
`sourceRoot="${pname}-${version}/src";`
It works, but we have to literally define it. Is there a simpler way to set sourceRoot as `<guessed sourceRoot>/src`?
