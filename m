From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'fonttools' requires a different Python: 2.7.17 not in '>=3.6'
Date: Mon, 28 Oct 2019 22:38:04 +0000
Message-ID: <72164.c547175785@nixpkgs.nixlore.dev>
In-Reply-To: <72164@nixpkgs.nixlore.dev>
References: <72164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72164#issuecomment-547175785
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean that it should be a dependency of `noto-fonts` or it is currently? In regard to "is currently" I don't see it as currently being a dependency. The only place `nototools` appears in noto-fonts/default.nix is in the following lines
```
[...]
    nativeBuildInputs = [ pngquant optipng which cairo pkgconfig imagemagick ]
                     ++ (with pythonPackages; [ python fonttools nototools ]);
[...]
```
as part of `noto-fonts-emoji` derivation. If you mean it should be, then how you get `nototools` to build on its own? If you change the nototools version to 0.2.0 which adds python3 support I get errors about missing font directories (these directories come from noto-fonts). What am I missing here?
