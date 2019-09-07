From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shuriken: init at 0.5.2
Date: Sat, 07 Sep 2019 21:15:31 +0000
Message-ID: <68246.rc321983643@nixpkgs.nixlore.dev>
In-Reply-To: <68246.patch.a02a326464c4@nixpkgs.nixlore.dev>
References: <68246@nixpkgs.nixlore.dev> <68246.patch.a02a326464c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68246#discussion_r321983643
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/shuriken/default.nix b/pkgs/applications/audio/shuriken/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    pushd src/SndLibShuriken
> +    ./configure --without-audio --without-s7
> +    make -w
> +    mv -v libsndlib_shuriken.a ../../lib/
> +    popd
> +  '';
> +
> +  meta = with stdenv.lib; {

Please include a `maintainer` if possible.
