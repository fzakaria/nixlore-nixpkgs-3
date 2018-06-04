From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.XMLParser fails to cross-compile
Date: Mon, 04 Jun 2018 03:15:39 +0000
Message-ID: <36675.c394223654@nixpkgs.nixlore.dev>
In-Reply-To: <36675@nixpkgs.nixlore.dev>
References: <36675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36675#issuecomment-394223654
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting this. ~~I think it's caused by the `check_lib` usage. http://search.cpan.org/~mattn/Devel-CheckLib-1.13/lib/Devel/CheckLib.pm Looks like it will use the native C compiler that was used to build perl to check if the linker flags work. Obviously this won't work when cross compiling.~~ Derp that's just a warning.
