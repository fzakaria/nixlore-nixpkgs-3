From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux is broken
Date: Fri, 07 Feb 2020 19:13:09 +0000
Message-ID: <79304.c583560569@nixpkgs.nixlore.dev>
In-Reply-To: <79304@nixpkgs.nixlore.dev>
References: <79304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79304#issuecomment-583560569
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That kind of unforseen usecase is exactly why nix-bisect is not just a tool, but a library ;) So you could write your own bisect script in python (a much more pleasant experience than doing so in bash).

I may add that feature to the CLI at some poing though, since its probably a pretty common usecase. `--force-builds` would probably be a better name, since we really want a *minimum* number of tries. Feel free to file an issue against https://github.com/timokau/nix-bisect :)
