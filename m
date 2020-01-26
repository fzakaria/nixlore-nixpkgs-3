From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxtrotgps
Date: Sun, 26 Jan 2020 11:08:47 +0000
Message-ID: <78436.rc370990443@nixpkgs.nixlore.dev>
In-Reply-To: <78436.patch.f18604531390@nixpkgs.nixlore.dev>
References: <78436@nixpkgs.nixlore.dev> <78436.patch.f18604531390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78436#discussion_r370990443
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foxtrotgps/default.nix b/pkgs/applications/misc/foxtrotgps/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    libexif
> +    sqlite.dev
> +    (python3Packages.python.withPackages (pythonPackages: with python3Packages;
> +    [ beautifulsoup4 feedparser sqlalchemy ]))
> +    ];
> +
> +  meta = with stdenv.lib; {
> +    description = ''

Maybe that would look better in the online pacakge list (https://nixos.org/nixos/packages.html)?
```suggestion
    description = "GPS/GIS application optimized for small screens"
    longDescription = ''
```
