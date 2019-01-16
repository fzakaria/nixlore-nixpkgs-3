From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-ipfs can't get a MIME type list
Date: Wed, 16 Jan 2019 20:59:12 +0000
Message-ID: <53550.c454938882@nixpkgs.nixlore.dev>
In-Reply-To: <53550@nixpkgs.nixlore.dev>
References: <53550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53550#issuecomment-454938882
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mailcap` seems reasonable small to be patched into the the go compiler.
At runtime only programs that actually depends on it would depend on mailcap.

$ du -sh /nix/store/7mmn8ri08z48vfj69c2h66f3g349ilq1-mailcap-2.1.48
80K     /nix/store/7mmn8ri08z48vfj69c2h66f3g349ilq1-mailcap-2.1.48

We already trigger rebuilds when updating iana-etc, I don't consider this a problem.
Our go ecosystem does not take long to recompile and only a few applications outside
of go depend on go applications.
