From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.GLUT: Fix freeglut.pc -> glut.pc
Date: Fri, 20 Dec 2019 19:37:55 +0000
Message-ID: <76073.c568060985@nixpkgs.nixlore.dev>
In-Reply-To: <76073@nixpkgs.nixlore.dev>
References: <76073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76073#issuecomment-568060985
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. @turboMaCk has pointed out that the Haskell library contains hacks that load `libglut.so` at run-time (or rather, try to load it) and therefore they don't need a dependency at build-time on the library since they load it themselves. We, however, need that build-time dependency so that our linker scripts can figure out the appropriate RPATH set to allow the library to find `libglut.so` when it tries to load it.

The relevant code is at <https://github.com/haskell-opengl/GLUT/blob/master/cbits/HsGLUT.c>.

In the light of this, I don't see a reasonable chance to convince upstream to declare a proper dependency. I guess this means that we can just merge this update and forget about it ... until next time.
