From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.GLUT: Fix freeglut.pc -> glut.pc
Date: Fri, 20 Dec 2019 02:35:26 +0000
Message-ID: <76073.c567762051@nixpkgs.nixlore.dev>
In-Reply-To: <76073@nixpkgs.nixlore.dev>
References: <76073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76073#issuecomment-567762051
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this really a issue with freeglut?  If the package is called freeglut but provides libglut and a glut.pc pkgconf file, isn't this inconsistency the issue?

Freeglut has the option of building with the FREEGLUT_REPLACE_GLUT=OFF and produce a freeglut.pc and libfreeglut libraries.  Or it can just add to freeglut/default.nix

  postFixup = ''
    ln -s glut.pc $dev/lib/pkgconfig/freeglut.pc
  '';

Or (I think) the package could be named glut with a freeglut alias added to nixpkgs.  Otherwise I suspect more than just Haskell's GLUT package will have to change, and we have another gratuitous inconsistency between version.

My novice instincts says we should follow Arch Linux's choice to just add the freeglut.pc link.
