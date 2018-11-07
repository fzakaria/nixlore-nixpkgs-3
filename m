From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Wed, 07 Nov 2018 16:22:25 +0000
Message-ID: <44439.c436683004@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-436683004
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not letting me comment inline for some reason, but `nixpkgs = pkgs` is also wrong. `nixpkgs` is supposed to be unimported nixpkgs, which `release.nix` will them import various ways. Really all relating to the NixOS tests needs some refactoring, both for correctness, and for performance in not evaluating nixpkgs too many times. The best thing to do is separate the tests from `release.nix`
