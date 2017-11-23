From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] newsboat: init at 2.10.1
Date: Thu, 23 Nov 2017 03:38:46 +0000
Message-ID: <31719.c346526046@nixpkgs.nixlore.dev>
In-Reply-To: <31719@nixpkgs.nixlore.dev>
References: <31719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31719#issuecomment-346526046
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great minds think alike 😄 .  Feel free to include me as a maintainer.

Notes from my PR:
+ `src`: use `fetchzip` instead of `fetchurl`, because I ran into bizarre nix-store problems that I believe were caused by the zip file's hash changing..but if you haven't run into it maybe that was just a mistake on my part.
+ `Makefile`: change `a2x` to `a2x --no-xmllint`, because the linter fails when it can't download the document's DTD in the build environment.  The make target silently swallows that error so the build succeeds but the man pages are nowhere to be found.
+ `config.sh`: change `ncurses5.4` to `ncurses`, because on darwin the former name is hard-coded. 
```
postPatch = ''
    substituteInPlace config.sh \
      --replace "ncurses5.4" "ncurses"
    substituteInPlace ./Makefile \
      --replace "a2x" "${asciidoc}/bin/a2x --no-xmllint"
  '';
```
+ `postInstall`: On all platforms (not just on darwin, like my PR mistakenly had), `cp -r $src/contrib $out`.  There's color themes and scripts in that folder which I want to use, so I want the folder to be in my profile.
