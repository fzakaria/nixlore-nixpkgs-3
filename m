From: "gfarrell" <gfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeglut/Haskell problem
Date: Sun, 05 Jan 2025 19:25:50 +0000
Message-ID: <32280.c2571726678@nixpkgs.nixlore.dev>
In-Reply-To: <32280@nixpkgs.nixlore.dev>
References: <32280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32280#issuecomment-2571726678
X-GitHub-Login: gfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having just tried to get an OpenGL programme running (using `gloss`) in a flake environment, and getting the same error (`user error (unknown GLUT entry glutInit)`), it seems that lots of people have this problem (there are many github issues and SO questions) but that it still isn't really fixed?

I have tried a flake with `nativeBuildInputs = with pkgs; [ libGL libGLU freeglut ]` and various combinations of these, with or without `mesa`, etc., but nothing fixes the issue for me.

It's unclear whether this is a problem with the haskell `GLUT` package, the `OpenGL` package, `nixpkgs`, or something else.

It works fine for me if I just don't use `nix` (I'm on Arch not NixOS).
