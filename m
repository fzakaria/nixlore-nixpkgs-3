From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: init at 1.12
Date: Fri, 03 Jan 2020 09:28:38 +0000
Message-ID: <74964.rc362746411@nixpkgs.nixlore.dev>
In-Reply-To: <74964.patch.9e633f5f5bb6@nixpkgs.nixlore.dev>
References: <74964@nixpkgs.nixlore.dev> <74964.patch.9e633f5f5bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74964#discussion_r362746411
X-GitHub-Login: FRidh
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

how about using `makeFlags = [ "-C mpy-cross" "-C ports/unix"];` instead of a custom `buildPhase`?
