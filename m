From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pd plugins
Date: Fri, 08 Dec 2017 23:12:33 +0000
Message-ID: <32465.rc155896947@nixpkgs.nixlore.dev>
In-Reply-To: <32465.rc155890899@nixpkgs.nixlore.dev>
References: <32465@nixpkgs.nixlore.dev> <32465.rc155890899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32465#discussion_r155896947
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/timbreid/default.nix b/pkgs/applications/audio/pd-plugins/timbreid/default.nix
> @@ -1,30 +1,45 @@
> [...]
>    unpackPhase = ''
> +    mkdir source
> +    cd source
>      unzip $src
> -    mv timbreID-0.6.0-src/tID/* .
> -    rm -rf timbreID-0.6.0-src/tID/
> -    rm -rf timbreID-0.6.0-src/INSTALL.txt
>    '';

without the unpackphase I get:
```
unpacking source archive /nix/store/lw38kd4a9j3bdhamr4ngr8apz46bww5z-timbreID-0.7.0-src.zip
unpacker produced multiple directories
builder for ‘/nix/store/gvgkzyjpr7dmzc2naa58nr7ivh3b7l3l-timbreid-0.7.0.drv’ failed with exit code 1
```
