From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] singular: run autoreconfHook
Date: Fri, 09 Feb 2018 03:23:51 +0000
Message-ID: <34724.c364324228@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724#issuecomment-364324228
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`I'm not sure if that's what you mean, but the build deliberately happens in $out (in the nix store) instead of the standard /tmp build dir, since sage doesn't seperate make and make install.`
Oh interesting thanks for the tip. how do you debug the package in a nix-shell then ? Is it possible to install in /tmp (so that nix-shell can run as plain user) and just `cp -r` the whole folder to $out during the installPhase ? 

`Edit: I'm still not quite sure if theres some problem with the singular build in sage. Could you clarify that?`
The latest automake stops when it sees `configure.in` instead of `configure.ac`. Thus the singular package should rename it to be compatible with newer automake.
