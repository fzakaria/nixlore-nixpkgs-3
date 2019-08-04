From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: init at 0.9.6
Date: Sun, 04 Aug 2019 01:24:13 +0000
Message-ID: <65853.rc310367077@nixpkgs.nixlore.dev>
In-Reply-To: <65853.patch.8c32ecd1f411@nixpkgs.nixlore.dev>
References: <65853@nixpkgs.nixlore.dev> <65853.patch.8c32ecd1f411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65853#discussion_r310367077
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sagittarius-scheme/default.nix b/pkgs/development/compilers/sagittarius-scheme/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +           export LD_LIBRARY_PATH="$(pwd)/build"
> +  '';
> +  nativeBuildInputs = [ pkgconfig cmake ];
> +
> +  buildInputs = builtins.concatLists [[ libffi boehmgc openssl zlib ]  odbcDeps];
> +
> +  meta = with stdenv.lib; {
> +    description = "Sagittarius Scheme is an R6RS/R7RS Scheme system";

From the nixpkgs manual:
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
