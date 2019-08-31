From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPAdes: init at 3.13.1
Date: Sat, 31 Aug 2019 16:06:53 +0000
Message-ID: <63082.rc319728792@nixpkgs.nixlore.dev>
In-Reply-To: <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
References: <63082@nixpkgs.nixlore.dev> <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63082#discussion_r319728792
X-GitHub-Login: aanderse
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

@bzizou can you please explain what you're doing with this, instead of just setting `sourceRoot` in the root of the derivation itself?
