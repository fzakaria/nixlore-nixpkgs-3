From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] traefik: init at 1.3.8
Date: Tue, 19 Sep 2017 02:31:59 +0000
Message-ID: <29243.rc139585076@nixpkgs.nixlore.dev>
In-Reply-To: <29243.patch.ad2004afd37f@nixpkgs.nixlore.dev>
References: <29243@nixpkgs.nixlore.dev> <29243.patch.ad2004afd37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29243#discussion_r139585076
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    url = "https://github.com/containous/traefik/releases/download/${version}/traefik-${version}.src.tar.gz";
> +    sha256 = "6fce36dd30bb5ae5f91e69f2950f22fe7a74b920e80c6b441a0721122f6a6174";
> +  };
> +
> +  buildInputs = [ go-bindata ];
> +  sourceRoot = ".";
> +  postUnpack = ''
> +  files=`ls`

Not sure if there is a nix way to do this but you probably at least want `ls -A` here to also get hidden files too. If find is available here (I'm not sure if it is?), then it may be more correct or robust to use it instead:

``` shell
find . -maxdepth 1 -not -path . -not path ./traefik -exec mv {} traefik \;
```

Otherwise if still using `mv`, it may be safer (in case of any 'unexpected' `ls` output, not sure) to use the `-t` option:

``` shell
mv -t traefik $files
```
