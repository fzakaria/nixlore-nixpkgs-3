From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rappel: init at unstable-2019-07-08
Date: Sat, 07 Sep 2019 20:28:08 +0000
Message-ID: <68282.rc321982410@nixpkgs.nixlore.dev>
In-Reply-To: <68282.rc321981927@nixpkgs.nixlore.dev>
References: <68282@nixpkgs.nixlore.dev> <68282.rc321981927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68282#discussion_r321982410
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/rappel/default.nix b/pkgs/development/misc/rappel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ libedit ];
> +  nativeBuildInputs = [ clang ];
> +
> +  makeFlags = "CC=clang";
> +
> +  installPhase = ''
> +    make
> +    cp -r bin $out/

the executable also needs `nasm`, so you could write it as:
```
  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    install -Dm755 -t $out/bin bin/rappel
    wrapProgram $out/bin/rappel --prefix PATH : "${nasm}/bin"

    runHook postInstall
  '';
```
