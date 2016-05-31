From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fails to build on darwin
Date: Tue, 31 May 2016 21:29:28 +0000
Message-ID: <15881.c222827017@nixpkgs.nixlore.dev>
In-Reply-To: <15881@nixpkgs.nixlore.dev>
References: <15881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15881#issuecomment-222827017
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll go ahead and revert it, but I'll need a Darwin user to fix it for me (since I can't test).

Probably you just need to filter `CMAKE_INSTALL_RPATH`. I realize this is inconvenient, but by default CMake uses some strange heuristics to guess the RPATH and that is Not Good.

I'm also a little startled that this causes _more_ paths to be retained. `CMAKE_INSTALL_RPATH` is built by looking at `-L` flags in `NIX_CFLAGS`, so every path it picks up should already be picked up by the compiler. I actually introduced this change so that _fewer_ paths would be retained (necessary for Qt/KDE).
