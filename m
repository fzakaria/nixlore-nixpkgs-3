From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feral Gamemode
Date: Thu, 18 Jun 2020 00:44:09 +0000
Message-ID: <84682.c645701525@nixpkgs.nixlore.dev>
In-Reply-To: <84682@nixpkgs.nixlore.dev>
References: <84682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84682#issuecomment-645701525
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also trying to package this. I've noticed that the binary of `gamemoded` doesn't contain its own derivations `lib` directory in it's rpath which seems to be the main cause of the issue. Does anyone know how to resolve this? I can manually patch the source to load the library from a specific location, but this would disallow the loading of 32 bit libs dynamically.

I'm sure a package can't depend on itself but there must be some way to get the package to know about it's own lib directory. I'm a bit surprised that this is not default behavior.
