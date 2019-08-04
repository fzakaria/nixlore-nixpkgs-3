From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: use static config for data files
Date: Sun, 04 Aug 2019 16:18:12 +0000
Message-ID: <65494.rc310393903@nixpkgs.nixlore.dev>
In-Reply-To: <65494.patch.f6ebeb801da4@nixpkgs.nixlore.dev>
References: <65494@nixpkgs.nixlore.dev> <65494.patch.f6ebeb801da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65494#discussion_r310393903
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -52,7 +52,8 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "prefix=$(out)" "FORCE_CC=cc" "FORCE_CXX=c++" "HOSTCXX=c++"
>                  "SAVEDIR=~/.crawl" "sqlite=${sqlite.dev}"
>                ] ++ lib.optional tileMode "TILES=y"
> -                ++ lib.optional enableSound "SOUND=y";
> +                ++ lib.optional enableSound "SOUND=y"
> +                ++ lib.optional stdenv.isDarwin "DATADIR=$(out)";

```suggestion
                ++ lib.optional stdenv.isDarwin "DATADIR=${placeholder ''out''}";
```

Rather useful nix buliltin. Can you do this for `prefix` too?
