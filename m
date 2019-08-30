From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_factorio:_experimental_0.17.52_=E2=86=92_0.17.6?= =?utf-8?q?6?=
Date: Fri, 30 Aug 2019 20:27:20 +0000
Message-ID: <67766.c526738451@nixpkgs.nixlore.dev>
In-Reply-To: <67766@nixpkgs.nixlore.dev>
References: <67766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67766#issuecomment-526738451
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer IIRC, because of the way the builder tries to fetch packages, it will fetch the body of the 401 unauthorized response and hash that, rather than give you the explanatory error message we've put into `pkgs/games/factorio/default.nix`. Maybe someone with expertise can help us get that shown in cases where the user hasn't provided the credentials cached in `~/.factorio/player-data.json`. Use instead something like this to test the alpha build: ```nix-build -E '(import <nixpkgs> { config = { allowUnfree = true; }; }).factor
io-headless.override { username = "<username>"; token = "<service-token>"; }'```
@artemist I fetched, built, and test ran the game, so these changes look good to me.
