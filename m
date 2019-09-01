From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Sun, 01 Sep 2019 11:12:37 +0000
Message-ID: <66390.rc319754646@nixpkgs.nixlore.dev>
In-Reply-To: <66390@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r319754646
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +                  else "qmake/mandelbulber.pro") ];
> +
> +  preBuild = ''
> +      substituteInPlace "src/system.cpp" --replace "/usr" "$out"
> +  '';
> +
> +  postFixup = ''
> +    for f in \

Thank you for the packaging!

Could you also patch these three example files?

```
/nix/store/slc8qi79n23wsripnj5vgrwjr9ylb8sm-mandelbulber2-2.19# rg /usr
[...]

share/mandelbulber2/examples/gradients - reflectance and transparency.fract
14:file_background /usr/share/mandelbulber2/textures/background3.jpg;

share/mandelbulber2/examples/gradients - specular highlights.fract
12:file_background /usr/share/mandelbulber2/textures/background3.jpg;

share/mandelbulber2/examples/transparency reflectance roughness textures.fract
14:file_background /usr/share/mandelbulber2/textures/background3.jpg;
```
