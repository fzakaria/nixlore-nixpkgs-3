From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpaper: init at unstable-2020-03-30
Date: Tue, 12 May 2020 19:07:54 +0000
Message-ID: <87689.rc423968688@nixpkgs.nixlore.dev>
In-Reply-To: <87689.patch.4d00d0aff307@nixpkgs.nixlore.dev>
References: <87689@nixpkgs.nixlore.dev> <87689.patch.4d00d0aff307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87689#discussion_r423968688
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    libX11
> +    libGL libglvnd
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "GLPaper is a wallpaper program for wlroots based wayland compositors such as sway that allows you to render glsl shaders as your wallpaper";
> +    homepage    = "https://bitbucket.org/Scoopta/glpaper";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

https://bitbucket.org/Scoopta/glpaper/src/a95db77088dfb5636a87f3743fc9b5eca70c1ae2/src/paper.c#lines-6:7
