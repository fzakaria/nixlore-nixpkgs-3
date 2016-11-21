From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-font: init at 2016-11-17
Date: Mon, 21 Nov 2016 16:32:31 +0000
Message-ID: <20581.rc88933083@nixpkgs.nixlore.dev>
In-Reply-To: <20581.rc88879994@nixpkgs.nixlore.dev>
References: <20581@nixpkgs.nixlore.dev> <20581.rc88879994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20581#discussion_r88933083
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/go-font/default.nix b/pkgs/data/fonts/go-font/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/truetype
> +    mkdir -p $out/share/doc/go-font
> +    cp font/gofont/ttfs/* $out/share/fonts/truetype
> +    mv $out/share/fonts/truetype/README $out/share/doc/go-font/LICENSE
> +  '';
> +
> +  meta = with stdenv.lib; {

The downside I see is: The system using `go-font` needs `git`, but I guess 99% of the time this doesn't really matter.
