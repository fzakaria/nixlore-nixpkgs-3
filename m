From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] texlive: 2019 (wip)
Date: Mon, 04 Nov 2019 19:41:07 +0000
Message-ID: <61469.c549514890@nixpkgs.nixlore.dev>
In-Reply-To: <61469@nixpkgs.nixlore.dev>
References: <61469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61469#issuecomment-549514890
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ctan sources-- aka everything in texlive that's not the core binaries :(

Actually, the "-texmf" tarball contains exactly those packages from CTAN. And, in theory, it should be possible to build our texlive using that 2.6 GB tarball. The problem is that we would have to duplicate their build system. This is not impossible to do, and, in fact, guix did this [1] (with mere 7k lines of handwritten Guile code). They overcome the problem of the big tarball by fetching from svn [2], but this probably would not work for us since we are looking to provide 3.5k individual packages unless we are going to break compatibility. Right now, I don't see any shortcuts on this path.

[1] https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/tex.scm?h=bf7b08c4fe7d14c25a83bde99f19eca1119d88ff
[2] https://git.savannah.gnu.org/cgit/guix.git/tree/guix/build-system/texlive.scm?h=bf7b08c4fe7d14c25a83bde99f19eca1119d88ff#n66
