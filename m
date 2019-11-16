From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.47 -> 2.60
Date: Sat, 16 Nov 2019 20:12:25 +0000
Message-ID: <73474.rc347105623@nixpkgs.nixlore.dev>
In-Reply-To: <73474.rc347086478@nixpkgs.nixlore.dev>
References: <73474@nixpkgs.nixlore.dev> <73474.rc347086478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73474#discussion_r347105623
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
> @@ -1,74 +1,72 @@
> [...]
> +    python
> +    pyqt5
> +  ]);
> +
> +  propagatedBuildInputs = [
> +    glm
> +  ] ++ stdenv.lib.optionals stdenv.isLinux [
> +    freeglut libGLU libGL mesa.osmesa

That setup came from the previous version of this build expression so I'd just left it in. I would guess that they are since the darwin optional part includes `OpenGL GLUT Cocoa` but I'm not sure.
