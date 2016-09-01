From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Thu, 01 Sep 2016 02:20:44 +0000
Message-ID: <6148.c243957882@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-243957882
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it has broke around April: http://hydra.nixos.org/build/39409734. It might have been related to the closure size stuff: http://hydra.nixos.org/api/scmdiff?type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev1=81cedab4f1fe9578e004ce03de5630a25c737a9e&rev2=39ebb01d6e8d19b042fe65d303234d0db27877eb.

I ended up adding the "--disable-bootstrap" flag in gcc because that's the only way to get it to compile. Perhaps that flag is inherently impure? I'm trying to build it now without that flag but if I recall it gives some very unclear error.
