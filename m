From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotty: wrap to prevent installing all the files in profile
Date: Sun, 07 Jan 2018 00:18:11 +0000
Message-ID: <33330.rc160037916@nixpkgs.nixlore.dev>
In-Reply-To: <33330.patch.6c6f620e5908@nixpkgs.nixlore.dev>
References: <33330@nixpkgs.nixlore.dev> <33330.patch.6c6f620e5908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33330#discussion_r160037916
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty-bare.nix b/pkgs/development/compilers/scala/dotty-bare.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv * $out
> +  '';
> +
> +  fixupPhase = ''
> +        for p in $out/bin/* ; do

If `$out/bin/*` here were to be replaced with `$(find $out/bin -type f ! -name common)`, conditions below would not be required.
