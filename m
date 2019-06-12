From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: split python module out
Date: Wed, 12 Jun 2019 00:47:35 +0000
Message-ID: <58859.rc292711270@nixpkgs.nixlore.dev>
In-Reply-To: <58859.rc292701151@nixpkgs.nixlore.dev>
References: <58859@nixpkgs.nixlore.dev> <58859.rc292701151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58859#discussion_r292711270
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -37,12 +37,22 @@ stdenv.mkDerivation rec {
> [...]
> +  outputs = [ "out" "dev" "python" ];
> +
> +  postInstall = ''
> +    moveToOutput include $dev
> +    moveToOutput lib/${python3.libPrefix} $python
> +    moveToOutput bin/vspipe $python
> +    wrapProgram $python/bin/vspipe \
> +        --prefix PYTHONPATH : $(toPythonPath $python)

It does work with binary programs (it iterally calls `wrapProgram` under the hood), but it relies on `$pythonPath` being set in the builder. This happens automatically for `buildPythonPackage`, but not for `stdenv.mkDerivation`.

You could either set `pythonPath` appropriately, or actually use `buildPythonPackage`, which would possibly be appropriate given it provides a Python library. I **suspect** if you do that and specify `format = "other";`, it may Just Work (tm) and you can drop the manual wrapping entirely, but I haven't tested it :man_shrugging:.
