From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Mon, 10 Jul 2017 17:48:13 +0000
Message-ID: <27174.c314182220@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-314182220
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So for you, nix-shell -p qt5.qtbase doesn't create the mentioned directory in $PWD?

@nh2 No, I mean: when I wrote the code, I wanted the directory to be in `$TMP` and I consider anything else a bug. I was not aware or did not recall the changes @avnix mentions.

> hack with nix_qt5 was introduced to avoid impurity from mktemp -d, because that paths somehow hit executables.

@avnik The builder is ultimately still impure because it would contain the value of `$TMP`, which can change from build to build.

I don't know which paths are included, but an educated guess: paths to header files, pulled in by `assert()`?

> What you think about make these temporary location a derivation (one per packages set)?

@avnik That would be great, but I do not know a way to create a derivation inside a builder.
