From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: init at 1.12
Date: Fri, 03 Jan 2020 09:53:34 +0000
Message-ID: <74964.rc362753722@nixpkgs.nixlore.dev>
In-Reply-To: <74964.rc362746411@nixpkgs.nixlore.dev>
References: <74964@nixpkgs.nixlore.dev> <74964.rc362746411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74964#discussion_r362753722
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/micropython/default.nix b/pkgs/development/interpreters/micropython/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig python3 ];
> +
> +  buildInputs = [ libffi readline ];
> +
> +  doCheck = true;
> +
> +  buildPhase = ''

`makeFlags = [ "-C mpy-cross" "-C ../ports/unix"];` did not work, so changed to `make -C mpy-cross; make -C ports/unix`
