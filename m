From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package gi-gdkx11 fails to build
Date: Wed, 22 Apr 2020 09:21:54 +0000
Message-ID: <77588.c617660919@nixpkgs.nixlore.dev>
In-Reply-To: <77588@nixpkgs.nixlore.dev>
References: <77588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77588#issuecomment-617660919
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR 

> Apart from backporting #79525 in the 20.03 is there a more appropriate fix ?

I think backporting #79525 is the appropriate fix.  Although you'll have to manually update the `pkgs/development/haskell-modules/hackage-packages.nix` file since it doesn't get updated automatically on the release branches.

> I understand why the haskell infrastructure in place would only works with unstable/master but then what is the point to propose a stable release based on it?

I'm not sure what you're asking here.

Are you asking why we have stable nixpkgs branches?  I think it is so that people have a stable base of packages to build upon without having to frequently update versions.  I guess it is the same reason most Linux distros are split into a rolling release and a non-rolling stable release.
