From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-demos: init at 8.4.0
Date: Wed, 04 Mar 2020 08:06:11 +0000
Message-ID: <74310.rc387502155@nixpkgs.nixlore.dev>
In-Reply-To: <74310.patch.b654a81d851c@nixpkgs.nixlore.dev>
References: <74310@nixpkgs.nixlore.dev> <74310.patch.b654a81d851c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74310#discussion_r387502155
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mesa-demos/default.nix b/pkgs/tools/graphics/mesa-demos/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [ freeglut glew libX11 libXext libGL libGLU mesa mesa.osmesa wayland ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Collection of demos and test programs for OpenGL and Mesa";
> +    homepage = https://www.mesa3d.org/;

```suggestion
    homepage = "https://www.mesa3d.org/";
```
