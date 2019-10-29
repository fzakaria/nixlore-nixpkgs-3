From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Tue, 29 Oct 2019 06:58:52 +0000
Message-ID: <72199.rc339915372@nixpkgs.nixlore.dev>
In-Reply-To: <72199.patch.82de91fe3032@nixpkgs.nixlore.dev>
References: <72199@nixpkgs.nixlore.dev> <72199.patch.82de91fe3032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199#discussion_r339915372
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
> @@ -1,49 +1,37 @@
> [...]
> -
> -  configurePhase = ''
> -      sed -i GNUmakefile \
> -        -e 's|-march=native|-fPIC|g' \
> -        -e '/^CXXFLAGS =/s|-g ||'
> -  '';
> -
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];

since the patch was removed
```suggestion
  nativeBuildInputs = lib.optional stdenv.isDarwin libtool;
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
```
/nix/store/5ys0r8acw7kx5daia5nshycrw0wwnn1g-bash-4.4-p23/bin/bash: libtool: command not found
make: *** [GNUmakefile:1281: libcryptopp.a] Error 127
builder for '/nix/store/yfz1wfwswwi17md6c3ipbzfh1mnb5wmd-crypto++-8.2.0.drv' failed with exit code 2
error: build of '/nix/store/yfz1wfwswwi17md6c3ipbzfh1mnb5wmd-crypto++-8.2.0.drv' failed
```
