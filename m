From: "kalricdev" <kalricdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start FreeCAD on Debian
Date: Sun, 12 Apr 2020 19:22:59 +0000
Message-ID: <73725.c612663855@nixpkgs.nixlore.dev>
In-Reply-To: <73725@nixpkgs.nixlore.dev>
References: <73725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73725#issuecomment-612663855
X-GitHub-Login: kalricdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find a little workaround for this problem on a non-nixos system (ubuntu 19.10)
the package I am using is rofi.

the command is:
`export FONTCONFIG_FILE=$(find /nix/store -name "fonts.conf")`

just create a shell script with that on the first line and at the second line put the name of the package you are executing, I also have problems with locales.

and this is the fix:
`export LOCALE_ARCHIVE=$(nix-build '<nixpkgs>' -A glibcLocales)/lib/locale/locale-archive`
