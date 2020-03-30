From: "mbarak" <mbarak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Mon, 30 Mar 2020 21:43:17 +0000
Message-ID: <83779.c606267363@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606267363
X-GitHub-Login: mbarak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been reading a lot of the internal code to figure things out.
`bundlerApp` uses `runCommand` from `trivial-builders` which uses the `stdenv`.
Unfortunately, `bundlerApp` doesn't support passing arbitrary values down to `mkDerivation`. That's why I tried `//` on the results of the `bundlerApp` call.

Thanks for the hint re `nix repl`. I didn't know that existed!
