From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Mon, 20 Aug 2018 09:21:26 +0000
Message-ID: <44896.c414252981@nixpkgs.nixlore.dev>
In-Reply-To: <44896@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#issuecomment-414252981
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the extpack test is now integrated inside the virtualbox vm tests, part of `nixos/release.nix` and not as a separate test file, as suggested initially.

However, from my understanding, unfree derivations should not be evaluated on hydra (and for that reason not land in cache.nixos.org) - instead I'd have guessed this would have blocked channel advancement - not sure what went wrong here…

We need to make sure this test gets skipped via hydra, either by putting it into a separate file not included from release.nix, or figuring out how to make hydra skip that specific test.
