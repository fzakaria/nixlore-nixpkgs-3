From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.hub: 2.9.0 -> 2.10.0
Date: Wed, 27 Feb 2019 21:29:10 +0000
Message-ID: <56478.rc260952503@nixpkgs.nixlore.dev>
In-Reply-To: <56478.patch.46c410055267@nixpkgs.nixlore.dev>
References: <56478@nixpkgs.nixlore.dev> <56478.patch.46c410055267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56478#discussion_r260952503
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
> @@ -13,7 +13,7 @@ buildGoPackage rec {
>      owner = "github";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0yxpr606xx23l8823hjqj16cvjjrwb28c7z08ml1pkfvaf7w4n81";
> +    sha256 = "1vvrc3k81jm9c664g0j9666i7ypn7n7jfyj4gxcybq3sg2d4di27";
>    };
>  
>    nativeBuildInputs = [ groff ronn utillinux glibcLocales ];

```suggestion
  nativeBuildInputs = [ groff ronn utillinux ];
```

Don't think we need it anymore.
Also need to remove the `LC_ALL=en_US.utf-8` bit below and use C.UTF-8
