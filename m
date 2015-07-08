From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nearly all tests: added meta section
Date: Wed, 08 Jul 2015 06:49:27 +0000
Message-ID: <8163.c119459140@nixpkgs.nixlore.dev>
In-Reply-To: <8163@nixpkgs.nixlore.dev>
References: <8163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8163#issuecomment-119459140
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The only reference I see where the position information is used is within `stdenv.mkDerivation` [here](https://github.com/NixOS/nixpkgs/blob/783975bbb5b6927133b01e46149fc31eab7006bc/pkgs/stdenv/generic/default.nix#L104-L127) and I have checked the source of Nix and Hydra whether this information is used for something else and I haven't found anything.
   
   So it seems it's really only used for debugging purposes (so you can query `meta.position` to find out about the definition of a derivation), the error that is thrown using that position information is already happening before the position is returned in `mkDerivation`.
   
   I'd say for NixOS tests, this is a non-issue because even if the position information is used, it might be better to directly point it to the call to `makeTest`, but I might have missed something.
   
   Maybe @edolstra can clarify?
2. Here, it might be a good idea then to add the meta attribute to the [`vm-test-run-${testName}` attributes](https://github.com/aszlig/nixpkgs/blob/ca4bdc30238619d033ca425a84bdc64948387d56/nixos/lib/testing.nix#L39-L67) instead, because that's what's recursively returned by `makeTest`. We just need to inherit the meta attribute in [`releaseTools.gcovReport`](https://github.com/NixOS/nixpkgs/blob/783975bbb5b6927133b01e46149fc31eab7006bc/pkgs/build-support/release/gcov-report.nix), where I'd suggest to just allow a meta attribute to be passed to `gcovReport` in order to keep it independent from VM tests.
