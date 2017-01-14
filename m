From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium-server-standalone: restore htmlunit-driver support
Date: Sat, 14 Jan 2017 00:19:59 +0000
Message-ID: <21868.rc96099126@nixpkgs.nixlore.dev>
In-Reply-To: <21868.patch.f0c230c2c7cc@nixpkgs.nixlore.dev>
References: <21868@nixpkgs.nixlore.dev> <21868.patch.f0c230c2c7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21868#discussion_r96099126
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/selenium/htmlunit-driver/default.nix b/pkgs/development/tools/selenium/htmlunit-driver/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  unpackPhase = "true";
> +
> +  buildInputs = [ ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/lib/${name}
> +    cp $src $out/share/lib/${name}/${name}.jar

```
installPhase = "install -D $src $out/share/lib/${name}/${name}.jar";
```
