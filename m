From: "maj0e" <maj0e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic.jemalloc` fails to build.
Date: Sat, 22 Jul 2023 15:43:44 +0000
Message-ID: <81197.c1646612355@nixpkgs.nixlore.dev>
In-Reply-To: <81197@nixpkgs.nixlore.dev>
References: <81197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81197#issuecomment-1646612355
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No updates, here is what I figured out, when I encountered this problem last year:
The linker complains about symbol relocation, which probably means, that "-fPIC" ("Position independent code") is turned on somewhere. This should only be enabled for shared libs and not for static libs.
As far as I know nixpkgs.stdenv should set this by default, "-fPIC" on for shared libs and off for static builds.

A quick search in the build log shows, that indeed "-fPIC" is used at various places in the static build. 

My attempts to disable it via 

`hardeningDisable = if isStatic then [ "pic" ] else [];`

were not succesful. Maybe someone more knowledgeable can give some hints or carry on from here.
