From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inform7: init at 6M62
Date: Mon, 05 Dec 2016 10:52:17 +0000
Message-ID: <20908.rc90841413@nixpkgs.nixlore.dev>
In-Reply-To: <20908.patch.8d926260ef93@nixpkgs.nixlore.dev>
References: <20908@nixpkgs.nixlore.dev> <20908.patch.8d926260ef93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20908#discussion_r90841413
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/inform7/default.nix b/pkgs/development/compilers/inform7/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out
> +    pushd $src
> +    ./install-inform7.sh --prefix $out
> +    popd
> +
> +    substituteInPlace "$out/bin/i7" \
> +      --replace "/usr/bin/perl" "${perl}/bin/perl"

Is this just patching the shebang?
