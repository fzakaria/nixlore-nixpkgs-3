From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Thu, 07 May 2020 17:42:30 +0000
Message-ID: <85463.rc421680396@nixpkgs.nixlore.dev>
In-Reply-To: <85463.patch.ef122b653043@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.patch.ef122b653043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r421680396
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ guile ];
> +  propagatedBuildInputs = [ libgcrypt ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Bindings to Libgcrypt for GNU Guile";
> +    homepage = "https://notabug.org/cwebber/guile-gcrypt";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ bqv ];

The commit order doesn't seem right. `bqv` is not defined yet here. The maintainer commit should be the first one.
