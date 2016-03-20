From: "tfheen" <tfheen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building weechat fails on Darwin (El Capitan)
Date: Sun, 20 Mar 2016 14:04:10 +0000
Message-ID: <13032.c198933361@nixpkgs.nixlore.dev>
In-Reply-To: <13032@nixpkgs.nixlore.dev>
References: <13032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13032#issuecomment-198933361
X-GitHub-Login: tfheen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've worked around this by putting:

`cmakeFlags = with stdenv.lib; ["-DCMAKE_FIND_FRAMEWORK=LAST"]`

in `nixpkgs/pkgs/applications/networking/irc/weechat/default.nix`

The problem is that cmake defaults to looking for frameworks before dylibs, and so ends up with the system python instead of the nix-provided one. I don't think my fix is the right one, I suspect this should rather be fixed by either having python providing a framework or flipping the default order for cmake.
