From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: init at 1.3.1
Date: Fri, 21 Sep 2018 11:57:57 +0000
Message-ID: <47112.rc219472634@nixpkgs.nixlore.dev>
In-Reply-To: <47112.patch.6539722622f8@nixpkgs.nixlore.dev>
References: <47112@nixpkgs.nixlore.dev> <47112.patch.6539722622f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47112#discussion_r219472634
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/twa/default.nix b/pkgs/tools/networking/twa/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +
> +  buildInputs = [ bash gawk curl netcat ];
> +
> +  installPhase = ''
> +    install -Dm 0755 twa "$out/bin/twa"

This needs to be wrapped with makeWrapper to have curl, netcat and ncurses in its PATH:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/phantomjs2/default.nix#L91
