From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11vnc: 0.9.13 -> 0.9.15, adding maintainer
Date: Wed, 17 Oct 2018 18:33:28 +0000
Message-ID: <48613.c430739830@nixpkgs.nixlore.dev>
In-Reply-To: <48613@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613#issuecomment-430739830
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least not in $out/bin.
It's definitely part of the 0.9.13 source files that get downloaded for the build process, but the only file that ends up in $out/bin is the main `x11vnc` executable and using the `-xdummy` switch and connecting to the session will throw an error because it can't find `Xdummy` in the PATH before continuing as if `-xdummy` was never supplied.

The same behaviour, missing Xdummy script and all, can be observed in Ubuntu 16.04 LTS and 18.04 LTS by the way (0.9.13).
