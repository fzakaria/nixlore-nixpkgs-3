From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Thu, 14 Nov 2019 06:29:16 +0000
Message-ID: <73145.rc346144183@nixpkgs.nixlore.dev>
In-Reply-To: <73145.patch.9767c6552079@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev> <73145.patch.9767c6552079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145#discussion_r346144183
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxsqliteplus/default.nix b/pkgs/development/libraries/wxsqliteplus/default.nix
> @@ -8,10 +9,12 @@ stdenv.mkDerivation rec {
> [...]
> -    sha1 = "yr9ysviv4hbrxn900z1wz8j32frimvx1";
> +    sha256 = "0mgfq813pli56mar7pdxlhwjf5k10j196rs3jd0nc8b6dkzkzlnf";
>    };
>  
> -  buildInputs = [ wxGTK wxsqlite3 sqlite ];
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +
> +  buildInputs = [ wxGTK wxsqlite3 sqlite gnome3.glib ];

```suggestion
  buildInputs = [ wxGTK wxsqlite3 sqlite glib ];
```

old alias
