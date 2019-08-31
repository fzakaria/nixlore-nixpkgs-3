From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ectool: init at 4.9
Date: Sat, 31 Aug 2019 03:04:19 +0000
Message-ID: <66494.rc319709103@nixpkgs.nixlore.dev>
In-Reply-To: <66494.patch.25923639dbcb@nixpkgs.nixlore.dev>
References: <66494@nixpkgs.nixlore.dev> <66494.patch.25923639dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66494#discussion_r319709103
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ectool/default.nix b/pkgs/tools/misc/ectool/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";
> +    sha256 = "0xkai65d3z9fivwscbkm7ndcw2p9g794xz8fwdv979w77n5qsdij";
> +  };
> +
> +  buildPhase = ''
> +    make -C util/ectool

How about?
```
makeFlags = [ 
  "PREFIX=${placeholder "out"}"
  "INSTALL=install"
];

preBuild = ''
  cd util/ectool
'';
```

Then I think you can drop the custom `installPhase`, though upstream should really be using `DESTDIR` too
> https://github.com/coreboot/coreboot/blob/master/util/ectool/Makefile#L38
