From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Sun, 21 Jan 2018 09:08:37 +0000
Message-ID: <34066.rc162805228@nixpkgs.nixlore.dev>
In-Reply-To: <34066.patch.321406a8315a@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev> <34066.patch.321406a8315a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#discussion_r162805228
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/3/default.nix b/pkgs/development/interpreters/python/pypy/3/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  enableParallelBuilding = true;  # almost no parallelization without STM
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://pypy.org/;
> +    description = "Fast, compliant alternative implementation of the Python language (3.5.3)";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

I think you can write
```
platforms = [ "x86_64-linux" ];
```
