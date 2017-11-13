From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Mon, 13 Nov 2017 13:12:48 +0000
Message-ID: <31478.rc150534026@nixpkgs.nixlore.dev>
In-Reply-To: <31478.rc150239812@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.rc150239812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150534026
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -0,0 +1,43 @@
> [...]
> +  propagatedBuildInputs = [ jre ] ;
> +  buildInputs = [ makeWrapper ] ;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv * $out
> +
> +    for p in $out/bin/* ; do

I reorganised a bit the phases, should be cleaner now. 

I can't make it work when wrapping `common` only...
