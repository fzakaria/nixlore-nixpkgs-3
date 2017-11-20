From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker & docker-machine-xhyve: enable darwin support
Date: Mon, 20 Nov 2017 19:29:19 +0000
Message-ID: <31737.c345802836@nixpkgs.nixlore.dev>
In-Reply-To: <31737@nixpkgs.nixlore.dev>
References: <31737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31737#issuecomment-345802836
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just for the protocol from the irc, the instantiation of the derivation on `x86_64-linux` is fine:
`nix-instantiate -A docker --show-trace --argstr system 'x86_64-linux' `
However, the borg uses the extra option `--option restrict-eval true`.

The error was in `with.platforms; linux ++ darwin; ` vs.  `with.platforms; [ linux darwin ]`, where latter is ` [["x86_64-linux" "i686-linux"] ["x86_64-darwin"]]`
