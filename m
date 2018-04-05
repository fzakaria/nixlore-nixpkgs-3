From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal: init at 2.0.5
Date: Thu, 05 Apr 2018 19:11:27 +0000
Message-ID: <38443.rc179571522@nixpkgs.nixlore.dev>
In-Reply-To: <38443.rc179559171@nixpkgs.nixlore.dev>
References: <38443@nixpkgs.nixlore.dev> <38443.rc179559171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38443#discussion_r179571522
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pywal/default.nix b/pkgs/misc/pywal/default.nix
> @@ -1,18 +1,24 @@
> [...]
>    preCheck = ''
>      mkdir tmp
>      HOME=$PWD/tmp
>    '';
> -  postCheck = ''
> -    rm -r tmp
> +  postFixup = ''
> +    wrapProgram $out/bin/wal --prefix PATH : ${stdenv.lib.makeBinPath [ imagemagick feh ]}

https://github.com/NixOS/nixpkgs/search?q=makeWrapperArgs, i.e.
```
makeWrapperArgs = [ "--prefix PATH : ${stdenv.lib.makeBinPath [ imagemagick feh ]}" ];
```
