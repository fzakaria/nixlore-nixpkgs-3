From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various fetchcargo improvements
Date: Sun, 15 Dec 2019 21:42:58 +0000
Message-ID: <74863.c565849807@nixpkgs.nixlore.dev>
In-Reply-To: <74863@nixpkgs.nixlore.dev>
References: <74863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74863#issuecomment-565849807
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide an usecase example, how you would use this?

Sure.

Here I use a custom unpackPhase for a Rust program that is very fussy
about where it is on disk in relation to its dependencies.  Without the
changes in this PR, doing this isn't possible because fetchcargo doesn't
know about the custom unpackPhase.

https://spectrum-os.org/git/nixpkgs/tree/pkgs/os-specific/linux/chromium-os/crosvm/default.nix

We have an open PR to add that package to Nixpkgs (#52353), and as you
can see it has to do something much more complicated, using several
intermediary src derivations, to work around this limitation of
fetchcargo.
