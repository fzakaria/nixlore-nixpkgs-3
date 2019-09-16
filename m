From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 21:14:13 +0000
Message-ID: <68935.rc324888857@nixpkgs.nixlore.dev>
In-Reply-To: <68935.rc324866328@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.rc324866328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324888857
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch b/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch
> @@ -0,0 +1,27 @@
> +From deaae6eddef5186bfd0e42e2c3ced39e26afa4d6 Mon Sep 17 00:00:00 2001

@luc-tielen Maybe you'd be able to just pull in this single patch:

https://github.com/simonmar/alex/pull/143/commits/deaae6eddef5186bfd0e42e2c3ced39e26afa4d6

```nix
pkgs.fetchpatch {
  url = "https://github.com/simonmar/alex/commit/deaae6eddef5186bfd0e42e2c3ced39e26afa4d6.patch";
  sha256 = "0x1v45rkmj194c41d1nqi3ihj9z4rsy8zvpfcd8p960g1fia7hhh";
}
```

(You'll need to change the sha256.)
