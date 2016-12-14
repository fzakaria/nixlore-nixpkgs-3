From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Wed, 14 Dec 2016 16:54:57 +0000
Message-ID: <21150.rc92438062@nixpkgs.nixlore.dev>
In-Reply-To: <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92438062
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgml/jade/default.nix b/pkgs/tools/text/sgml/jade/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    export CXXFLAGS="$CXXFLAGS -fpermissive"
> +    chmod 755 configure
> +  '';
> +
> +  installPhase = ''
> +    cd "$NIX_BUILD_TOP/$name-$version"
> +    install -d -m755 "$out"/lib
> +    make DESTDIR="$out" install

You can rather do:
```
  makeFlags = [ "DESTDIR=$(out)" ];
  preInstall = ''install -d -m755 "$out"/lib'';
  postInstall = ''mv "$out/bin/sx" "$out/bin/sgml2xml"'';
```
This way you'd reuse default `installPhase` which runs Make.
