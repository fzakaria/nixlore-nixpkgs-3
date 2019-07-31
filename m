From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: fix native messaging manifest path
Date: Wed, 31 Jul 2019 05:29:00 +0000
Message-ID: <65488.rc309043744@nixpkgs.nixlore.dev>
In-Reply-To: <65488.patch.c73ff37cd560@nixpkgs.nixlore.dev>
References: <65488@nixpkgs.nixlore.dev> <65488.patch.c73ff37cd560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65488#discussion_r309043744
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passff-host/default.nix b/pkgs/tools/security/passff-host/default.nix
> @@ -1,27 +1,32 @@
> [...]
>      sed -i 's#COMMAND = "pass"#COMMAND = "${pass}/bin/pass"#' src/passff.py
>    '';
>  
>    installPhase = ''
> -    install -D bin/testing/passff.py $out/share/passff-host/passff.py
> -    cp bin/testing/passff.json $out/share/passff-host/passff.json
> -    substituteInPlace $out/share/passff-host/passff.json \
> +    substituteInPlace bin/$version/passff.json \

This is referencing the environment variable `version` from the nix expression right?

It would be safer to do
```suggestion
    substituteInPlace bin/${version}/passff.json \
```

anywhere else too.
