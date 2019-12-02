From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 01:17:26 +0000
Message-ID: <51721.rc352390517@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352390517
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,101 @@
> [...]
> +    postInstall = ''
> +      cp ../lib/gawkextlib.h $out/lib/.
> +    '';
> +  });
> +in {
> +
> +  # callPackage injects extra items into the root attrSet
> +  full = {

`gawkextlib-extensions.full.json` would look a bit strange. Maybe just reduce nesting and define `full` in some pedestrian way:
```
full = [ abort aregex csv errno gd haru json lmdb mbs mpfr nl_langinfo pgsql select xml timex ];
```
