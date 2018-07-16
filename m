From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I don't believe super in extends is the unmodified input
Date: Mon, 16 Jul 2018 15:08:11 +0000
Message-ID: <15280.c405279650@nixpkgs.nixlore.dev>
In-Reply-To: <15280@nixpkgs.nixlore.dev>
References: <15280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15280#issuecomment-405279650
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 @nbp [Here is the code](https://git.computecanada.ca/nix/ccpkgs/blob/6971b0766bca214d3382cdc3bfdfdfb5dc4a2759/pkgs/opengl/default.nix) I mentioned in my prior post for reference

Ideally, I wanted to base my setup hook on the version of virtualglLib that existed before my overlay.  That is, what I would like to have said is
```
    let
      virtualglLib = super.virtualglLib;
    in
      ...;
```
but, because super is closed over the final package set, `super.virtualglLib` is tainted by my overlay through the closure of it's dependencies.  So, instead I had to go with
```
    let
      mesa_noglu = super.mesa_noglu;
      mesa_glu = super.mesa_glu.override { inherit mesa_noglu; };
      mesa = buildEnv {
        name = "mesa-${mesa_noglu.version}";
        paths = [ mesa_noglu.dev mesa_noglu.out mesa_glu mesa_glu.dev ];
        meta = {
          platforms = lib.platforms.unix;
        };
      };
      libGL = mesa_noglu;
      libGLU = mesa_glu;
      libGLU_combined = mesa;
      virtualglLib = (super.virtualglLib.override { inherit libGLU_combined fltk; });
      fltk = super.fltk.override { inherit libGLU_combined freeglut; };
      freeglut = super.freeglut.override { inherit libGL libGLU; };
    in
      ...;
```
which is just plain unpleasant.  It is also quite a bit more fragile as it can break anytime the closure of dependencies changes.
