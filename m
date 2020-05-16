From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glpaper: init at unstable-2020-03-30
Date: Sat, 16 May 2020 20:29:54 +0000
Message-ID: <87953.rc426188388@nixpkgs.nixlore.dev>
In-Reply-To: <87953.rc426186217@nixpkgs.nixlore.dev>
References: <87953@nixpkgs.nixlore.dev> <87953.rc426186217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87953#discussion_r426188388
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchhg {
> +    url = "https://hg.sr.ht/~scoopta/glpaper";
> +    rev = "a95db77088dfb5636a87f3743fc9b5eca70c1ae2";
> +    sha256 = "04y12910wvhy4aqx2sa63dy9l6nbs7b77yqpdhc96x2b3mgzgjfs";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ];
> +  buildInputs = [ wayland wayland-protocols wlroots libX11 libGL ];

wlroots or wayland-protocols do not seem to be required

```suggestion
  buildInputs = [
    wayland
    libX11 # required by libglvnd
    libGL
  ];
```
