From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 0.187.0 -> 0.199.0
Date: Mon, 08 Jun 2015 20:58:41 +0000
Message-ID: <7879.c110137263@nixpkgs.nixlore.dev>
In-Reply-To: <7879@nixpkgs.nixlore.dev>
References: <7879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7879#issuecomment-110137263
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked into it, I instead started working on packaging atom from source, although I have been busy the last couple of weeks.  However because the main atom developer can't write a build system to save his life, it is proving more difficult than I anticipated.  The build system vendors dependencies through nested git submodules and there is no way to override this behavior.  With this, not only do you have to patch atom, but all of it's vendored dependencies too where necessary.  Most of the problems are with building electron(previously atom-shell), but the nodejs/npm crap for atom itself wants to write files all over the filesystem so I still have to figure that out, I'll have to look at npm2nix and other hacks.
Related: https://github.com/NixOS/nixpkgs/issues/6689

In the meantime, atom is probably just missing udev and a few other dependencies. I don't have a definitive list to compare against, but I am working on one though.  I'll see if I can take care of this tonight as a hack in the mean time and bump it to 207.
