From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: 2.48 -> 2.55 (and add options)
Date: Mon, 23 Mar 2020 17:23:07 +0000
Message-ID: <83114.rc396623476@nixpkgs.nixlore.dev>
In-Reply-To: <83114.patch.1f86f1ad53a8@nixpkgs.nixlore.dev>
References: <83114@nixpkgs.nixlore.dev> <83114.patch.1f86f1ad53a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83114#discussion_r396623476
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/gwyddion/default.nix b/pkgs/applications/science/chemistry/gwyddion/default.nix
> @@ -1,17 +1,67 @@
> [...]
> -    url = "mirror://sourceforge/gwyddion/files/gwyddion/${version}/gwyddion-${version}.tar.xz";
> -    sha256 = "119iw58ac2wn4cas6js8m7r1n4gmmkga6b1y711xzcyjp9hshgwx";
> +    url = "mirror://sourceforge/gwyddion/gwyddion-${version}.tar.xz";
> +    sha256 = "0l00zszvginpriv12idc0y1x28qmicdmrwkqa007srkxvrdgxwdi";
>    };
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ gtk2 ];
> +  nativeBuildInputs = [ pkgconfig file ];

please use canonical pkg-config name, instead of alias
```suggestion
  nativeBuildInputs = [ pkg-config file ];
  
```
