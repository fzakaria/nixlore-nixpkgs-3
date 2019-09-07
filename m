From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rappel: init at unstable-2019-07-08
Date: Sat, 07 Sep 2019 19:57:23 +0000
Message-ID: <68282.rc321981608@nixpkgs.nixlore.dev>
In-Reply-To: <68282.patch.77783268da5d@nixpkgs.nixlore.dev>
References: <68282@nixpkgs.nixlore.dev> <68282.patch.77783268da5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68282#discussion_r321981608
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/rappel/default.nix b/pkgs/development/misc/rappel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    make
> +    cp -r bin $out/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/yrp604/rappel";
> +    description = "A pretty janky assembly REPL";
> +    license = "stdenv.lib.licenses.free";

https://github.com/yrp604/rappel/blob/master/LICENSE looks like a 4-clause BSD license, so I think this should be

```
license = licenses.bsdOriginal;
```

(not a string)
