From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get $buildPhase from a sub-shell of nix-shell
Date: Tue, 24 Jul 2018 02:52:47 +0000
Message-ID: <43405.c407263794@nixpkgs.nixlore.dev>
In-Reply-To: <43405@nixpkgs.nixlore.dev>
References: <43405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43405#issuecomment-407263794
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the answer. Ideally I would like not have to tell the plugin the attribute path "hello" so that neomake can run automatically without me specifying `Neomake hello`.
If I am already in a nix-shell, I can pick up the derivation name from "$name" (and still it's not an environment variable so once I launch nvim, the value disappears) but that's slow, is there a way to pick it up the attribute path instead ?
Maybe my best bet is to wrap nix-shell so that it exports its command line as an environment variable, I can then parse it later to get the attribute path and use your command to retrieve the buildPhase.
