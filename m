From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 21:16:46 +0000
Message-ID: <45638.rc213118369@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213102024@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213102024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213118369
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    url = "https://github.com/ar-/incron/archive/0.5.12.tar.gz";
> +    sha256 = "14cgsfyl43pd86wy40m1xwr7ww023n2jyks66ngybz5s4gbhps6c";
> +  };
> +
> +  patches = [ ./default_path.patch ];
> +
> +  prePatch = ''
> +    sed -i "s|PREFIX = /usr/local|PREFIX = $out|g" Makefile

Right, the issue is that you are overriding `installPhase`. The [default `installPhase`](https://github.com/NixOS/nixpkgs/blob/b4a5b3efab93e13e31f0ac9b89254f6c2d01e04c/pkgs/stdenv/generic/setup.sh#L1063-L1083) does something like `make $makeFlags $installFlags $installTargets`.

You could switch to something like the following:

```nix
  installFlags = [ "PREFIX=$(out)" ];
  installTargets = [ "install-man" ];

  preInstall = ''
    mkdir -p $out/bin

    # make install doesn't work because setuid and permissions
    # just manually install the binaries instead
    cp incrond incrontab $out/bin/
  '';
```
