From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: use filterSource instead of cleanSource
Date: Mon, 07 Jan 2019 23:20:21 +0000
Message-ID: <52594.c452117651@nixpkgs.nixlore.dev>
In-Reply-To: <52594@nixpkgs.nixlore.dev>
References: <52594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52594#issuecomment-452117651
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops the commit message was outdated.

It does use the API from cleanSourceWith:

https://github.com/NixOS/nixpkgs/blob/master/lib/sources.nix#L35-L51

which was changed in #33312. Using ```nixpkgs.outPath``` restores to how things worked before that behavior.
