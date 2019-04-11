From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: init at 0.4.0
Date: Thu, 11 Apr 2019 12:27:48 +0000
Message-ID: <59306.rc274396985@nixpkgs.nixlore.dev>
In-Reply-To: <59306.patch.9e236d63dbc3@nixpkgs.nixlore.dev>
References: <59306@nixpkgs.nixlore.dev> <59306.patch.9e236d63dbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59306#discussion_r274396985
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoSha256 = "0awfq9fhcin2q6mvv54xw6i6pxhdp9xa1cpx3jmpf3a6h8l6s9wp";
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A handy way to save and run project-specific commands";
> +    homepage = https://github.com/casey/just;
> +    license = with licenses; [ cc0 ];

`license` is not a list. Use something like `license = licenses.cc0;`
