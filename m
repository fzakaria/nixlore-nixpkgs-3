From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: xelatex doesn't see fonts
Date: Fri, 31 Mar 2017 05:19:14 +0000
Message-ID: <24485.c290618477@nixpkgs.nixlore.dev>
In-Reply-To: <24485@nixpkgs.nixlore.dev>
References: <24485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24485#issuecomment-290618477
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XeLaTeX from `nixpkgs`, on darwin, uses fontconfig (maybe this is an issue that can be addressed).

I don’t know how to compile your document in a pure shell, but in an impure environment you can:

 - install fontconfig and the desired fonts (with `nix-env -iA nixpkgs.fontconfig nixpkgs.lmodern`);
 - make fontconfig willing to use our impure setting: `export FONTCONFIG_FILE=$HOME/.nix-profile/etc/fonts/fonts.conf`
 - update the font cache `fc-cache -f --verbose`
 - check that `fc-match "Latin Modern Sans"` returns something appropriate (e.g. `lmsans10-regular.otf: "Latin Modern Sans" "10 Regular"`)
 - run XeLaTeX in a nix shell `nix-shell -p "(texlive.combine { inherit (texlive) scheme-basic xetex xetex-def fontspec euenc; })" --command 'xelatex fontspec-test.tex'`
