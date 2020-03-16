From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aucatctl: init at 0.1
Date: Mon, 16 Mar 2020 08:23:05 +0000
Message-ID: <82556.rc392848713@nixpkgs.nixlore.dev>
In-Reply-To: <82556.patch.756e16a1d26a@nixpkgs.nixlore.dev>
References: <82556@nixpkgs.nixlore.dev> <82556.patch.756e16a1d26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82556#discussion_r392848713
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aucatctl/default.nix b/pkgs/applications/audio/aucatctl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://www.sndio.org/${pname}-${version}.tar.gz";
> +    sha256 = "524f2fae47db785234f166551520d9605b9a27551ca438bd807e3509ce246cf0";
> +  };
> +
> +  buildInputs = [ sndio ]
> +    ++ stdenv.lib.optional (!stdenv.isDarwin && !stdenv.hostPlatform.isBSD)

Oh, is there no `stdenv.isBSD`? in that case, this should be

```suggestion
    ++ stdenv.lib.optional (!stdenv.isDarwin && !stdenv.targetPlatform.isBSD)
```
