From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3{5,6}: Reintroduce bytecode determinism
Date: Thu, 18 Apr 2019 04:56:37 +0000
Message-ID: <59796.c484355897@nixpkgs.nixlore.dev>
In-Reply-To: <59796@nixpkgs.nixlore.dev>
References: <59796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59796#issuecomment-484355897
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, given the [small list of affected derivations](https://gist.github.com/1350ce590bf8ceca6f679bd8cccf47dc) for `staging`, I've gone ahead and moved the PR target to `master`, as well as ran `nix-review` locally, which came up clean, save for one package.

Turns out pyflame was already broken (https://github.com/NixOS/nixpkgs/issues/52827, patched-ish at https://github.com/NixOS/nixpkgs/pull/52828), but I patched and cleaned that up before running into that PR, so I submitted it over at #59814. `nix-review` is fully clean with that commit on top of this.
