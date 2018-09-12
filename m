From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headphones: init at 0.5.19
Date: Wed, 12 Sep 2018 19:46:23 +0000
Message-ID: <46514.rc217164493@nixpkgs.nixlore.dev>
In-Reply-To: <46514.rc216838603@nixpkgs.nixlore.dev>
References: <46514@nixpkgs.nixlore.dev> <46514.rc216838603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46514#discussion_r217164493
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headphones/default.nix b/pkgs/servers/headphones/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dontBuild = true;
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ python2 ];
> +
> +  installPhase = ''

Not likely as they reference files that would be in the nix store so you'd have to patch all of them.
But if you did they should go to `$out/bin` since they're utility scripts.
