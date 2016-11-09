From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: init at 2016.11.16
Date: Wed, 09 Nov 2016 15:51:45 +0000
Message-ID: <20263.rc87218686@nixpkgs.nixlore.dev>
In-Reply-To: <20263@nixpkgs.nixlore.dev>
References: <20263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20263#discussion_r87218686
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bloaty/default.nix b/pkgs/tools/misc/bloaty/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sed -i 's,c++filt,${binutils}/bin/c++filt,' src/bloaty.cc
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 {.,$out/bin}/bloaty
> +  '';
> +
> +  meta = with stdenv.lib; {

Would you like to maintain the package?
