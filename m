From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: manim
Date: Mon, 30 Dec 2019 16:53:48 +0000
Message-ID: <60284.c569732463@nixpkgs.nixlore.dev>
In-Reply-To: <60284@nixpkgs.nixlore.dev>
References: <60284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60284#issuecomment-569732463
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using this package and got this error message:

```
sh: latex: команда не найдена
Traceback (most recent call last):
  File "/nix/store/z0y0vajvszj398n2i9vz6njzd73fim2i-manim-0.1.10/lib/python3.7/site-packages/manimlib/extract_scene.py", line 150, in main
    scene = SceneClass(**scene_kwargs)
  File "/nix/store/z0y0vajvszj398n2i9vz6njzd73fim2i-manim-0.1.10/lib/python3.7/site-packages/manimlib/scene/scene.py", line 52, in __init__
    self.construct()
  File "1.py", line 20, in construct
    title = TextMobject("This is some \\LaTeX")
  File "/nix/store/z0y0vajvszj398n2i9vz6njzd73fim2i-manim-0.1.10/lib/python3.7/site-packages/manimlib/mobject/svg/tex_mobject.py", line 144, in __init__
    self, self.arg_separator.join(tex_strings), **kwargs
  File "/nix/store/z0y0vajvszj398n2i9vz6njzd73fim2i-manim-0.1.10/lib/python3.7/site-packages/manimlib/mobject/svg/tex_mobject.py", line 44, in __init__
    self.template_tex_file_body
  File "/nix/store/z0y0vajvszj398n2i9vz6njzd73fim2i-manim-0.1.10/lib/python3.7/site-packages/manimlib/utils/tex_file_writing.py", line 19, in tex_to_svg_file
    dvi_file = tex_to_dvi(tex_file)
  File "/nix/store/z0y0vajvszj398n2i9vz6njzd73fim2i-manim-0.1.10/lib/python3.7/site-packages/manimlib/utils/tex_file_writing.py", line 67, in tex_to_dvi
    "See log output above or the log file: %s" % log_file)
Exception: Latex error converting to dvi. See log output above or the log file: Tex/081b5f87a6472151.log
```

Apparently manim tries to execute command latex without specifying absolute path to /nix/store/.../bin/latex.

Update: As I understand now texlive.combined.scheme-full is omitted from propagatedBuildInputs intentionally to reduce the size of the dependencies. Adding it fixed the problem. Do you think manim has many usages without tex? My understanding is that users of manim will have tex installed anyway.
