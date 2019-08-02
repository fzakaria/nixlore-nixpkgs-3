From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Fri, 02 Aug 2019 20:38:24 +0000
Message-ID: <65724.c517837197@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-517837197
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I meant how you have to manually override `buildPhase` `installPhase` to run `make` manually.  By doing what I suggested it will be the hooks in `setup.sh` which will do this already.

I believe that if you do that you'll just need to  set `PREFIX` in `makeFlags` and `PYTHONPATH` or `PYTHON` in `installFlags`.

Edit: rephrased since I might have been incoherent at the time of writing :smile:
