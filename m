From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails silently: nix-env -v -i -A nixos.oraclejdk8
Date: Sun, 15 Apr 2018 12:59:41 +0000
Message-ID: <38952.c381404732@nixpkgs.nixlore.dev>
In-Reply-To: <38952@nixpkgs.nixlore.dev>
References: <38952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38952#issuecomment-381404732
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed… With unfree packages allowed, `nix-env` should produce the right error message.

So we've got several actual bugs here:

 - `requireFile` doesn't exit with a nonzero error code, instead only failing to produce the outputs (making a PR for that just now)
 - `nix-env -i` ignores evaluation errors even if no derivations are produced
 - `nix build` does not print the log for derivations with missing outputs (arguable)
