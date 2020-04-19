From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] crystal: change all crystal programs to use buildCrystalPackage and update pkgs
Date: Sun, 19 Apr 2020 15:21:18 +0000
Message-ID: <83054.c616160748@nixpkgs.nixlore.dev>
In-Reply-To: <83054@nixpkgs.nixlore.dev>
References: <83054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83054#issuecomment-616160748
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just seeing your comment about the attrset now, so that has not been addressed.

I hijacked my own PR to clean up the various crystal bits we carry to have them all up to date and using `buildCrystalPackage`. Few things to note:

1. we now run tests unless disabled
2. instead of the fugly bash/nix combo that tries to find the right thing to build, we simply make it configurable similar to how it works for python using a `format` attr.
3. I have a vendored version of `shards` which I think we should stick under the nixos/nix-community org for the future.
4. some of them are pinned against older crystal versions. I did that directly with each program instead of `all-packages.nix` to avoid forgetting about it at the next update cycle. I don't use `mint`, so I haven't tried that. But it compiles and the tests pass.
5. I had initially undone your work to move `shards` to `buildCrystalPackage` but with the configurable `format` we avoid the cyclical dependency.
