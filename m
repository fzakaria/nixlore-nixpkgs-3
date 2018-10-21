From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaosd: init at 0.2.7-9-g177589f
Date: Sun, 21 Oct 2018 17:34:42 +0000
Message-ID: <48338.rc226871220@nixpkgs.nixlore.dev>
In-Reply-To: <48338.patch.232b2d7bc0b1@nixpkgs.nixlore.dev>
References: <48338@nixpkgs.nixlore.dev> <48338.patch.232b2d7bc0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48338#discussion_r226871220
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaosd/default.nix b/pkgs/development/libraries/libaosd/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "atheme-legacy";
> +    repo   = "libaosd";
> +    rev    = "${version}";
> +    sha256 = "1cn7k0n74p6jp25kxwcyblhmbdvgw3mikvj0m2jh4c6xccfrgb9a";
> +  };
> +
> +  buildInputs = [autoconf automake pkgconfig cairo pango libX11 libXcomposite];

```suggestion
  nativeBuildInputs = [ autoconf automake pkgconfig ];
  buildInputs = [ cairo pango libX11 libXcomposite ];
  enableParallelBuilding = true;
```
