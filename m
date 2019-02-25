From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candle: init at 1.1
Date: Mon, 25 Feb 2019 06:08:49 +0000
Message-ID: <56328.rc259686162@nixpkgs.nixlore.dev>
In-Reply-To: <56328.patch.7b5318f06507@nixpkgs.nixlore.dev>
References: <56328@nixpkgs.nixlore.dev> <56328.patch.7b5318f06507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56328#discussion_r259686162
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    qmake
> +    buildPhase
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp Candle $out/bin/
> +  '';

Make sure to run the ```pre``` and ```post``` hooks, so others can easily override and you can combine the ```mkdir/cp``` calls into one ```install``` like this:

```
    runHook preInstall

    install -Dm755 Candle $out/bin/candle

    runHook postInstall
```

It would be nice if you installed the README as well as well as any other relevant documentation (if any).
