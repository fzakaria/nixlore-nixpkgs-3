From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headphones: init at 0.5.19
Date: Mon, 17 Sep 2018 05:43:24 +0000
Message-ID: <46514.rc217952418@nixpkgs.nixlore.dev>
In-Reply-To: <46514.rc217606027@nixpkgs.nixlore.dev>
References: <46514@nixpkgs.nixlore.dev> <46514.rc217606027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46514#discussion_r217952418
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headphones/default.nix b/pkgs/servers/headphones/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ python2 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -R {data,headphones,lib,Headphones.py} $out/
> +
> +    makeWrapper $out/Headphones.py $out/bin/headphones

Hm. As the `lib/` layout is not for importing this as a library package anyway, in such cases I do something like `$out/lib/headphones`, copy the entire source-directory there, then wrap the scripts from there.
