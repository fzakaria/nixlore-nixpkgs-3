From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: init at 1.12
Date: Thu, 05 Dec 2019 00:35:49 +0000
Message-ID: <74964.rc354058485@nixpkgs.nixlore.dev>
In-Reply-To: <74964.rc353881097@nixpkgs.nixlore.dev>
References: <74964@nixpkgs.nixlore.dev> <74964.rc353881097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74964#discussion_r354058485
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/micropython/default.nix b/pkgs/development/interpreters/micropython/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pushd ports/unix
> +    make
> +    popd
> +  '';
> +
> +  checkPhase = ''
> +    pushd tests
> +    MICROPY_MICROPYTHON=../ports/unix/micropython ${pkgs.python3}/bin/python3 ./run-tests

Fixed
