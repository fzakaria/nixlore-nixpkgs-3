From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gh: fix authentication
Date: Thu, 20 Feb 2020 05:23:18 +0000
Message-ID: <80604.rc381766710@nixpkgs.nixlore.dev>
In-Reply-To: <80604.patch.ea6df470e77a@nixpkgs.nixlore.dev>
References: <80604@nixpkgs.nixlore.dev> <80604.patch.ea6df470e77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80604#discussion_r381766710
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
> @@ -27,6 +27,18 @@ buildGoModule rec {
> [...]
> +  patches = [
> +    (
> +      fetchpatch {
> +        url = "https://github.com/cli/cli/commit/213f4a5333c21020da030012979bd326a34fb28c.patch";
> +        sha256 = "0sp52khbbq8cfxgqs77qzxrmi7zwb12dnqps5z8sk063y30i97zp";
> +      }
> +    )
> +  ];

are you using nixpkgs-fmt? This format is actually a bug
```
patches = [
  (fetchpatch {
    url = ...
    sha256 = ...
  })
];
