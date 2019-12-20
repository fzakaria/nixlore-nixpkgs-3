From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.GLUT: Fix freeglut.pc -> glut.pc
Date: Fri, 20 Dec 2019 15:58:44 +0000
Message-ID: <76073.c567974201@nixpkgs.nixlore.dev>
In-Reply-To: <76073@nixpkgs.nixlore.dev>
References: <76073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76073#issuecomment-567974201
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, I have compared the 19.09 with unstable, and freeglut going from 3.0.0 to 3.2.1 caused the
pkg-config file to be intentionally renamed from freeglut.pc to glut.pc during the install.  This is not a backward compatible change.

This is controlled by freeglut's cmake option FREEGLUT_REPLACE_GLUT defaulting to ON (unless on WIndows).  Previously this flag did not trigger this rename.

I'm not sure if NixOS has a policy about such situations, but it would seem to make sense that a uniform way was chosen to deal with package names not being the same than the dependency they provide.
