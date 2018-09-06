From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayfire: init at 3.6.1
Date: Thu, 06 Sep 2018 07:56:44 +0000
Message-ID: <46133.rc215528604@nixpkgs.nixlore.dev>
In-Reply-To: <46133.patch.a9563a51cac6@nixpkgs.nixlore.dev>
References: <46133@nixpkgs.nixlore.dev> <46133.patch.a9563a51cac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46133#discussion_r215528604
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    cd $out && mv arrayfire/* .
> +    rm -rf arrayfire
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Multiplatform library for parallel GPU computation";
> +    homepage = http://www.arrayfire.com/;
> +    maintainers = with maintainers; [ "jmagoon" ];

`"jmagoon"` should not be a string, but refer to the `jmagoon` name from stdenv.lib.maintainers.
