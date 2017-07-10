From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add release test for installing NixOS without internet connection
Date: Mon, 10 Jul 2017 14:10:34 +0000
Message-ID: <27255.c314117274@nixpkgs.nixlore.dev>
In-Reply-To: <27255@nixpkgs.nixlore.dev>
References: <27255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27255#issuecomment-314117274
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do the current installer tests not test that? Nothing inside a VM test (on Hydra at least) should have an internet connection (due to sandboxing), and we have pretty extensive NixOS installer testing. cc @grahamc who's worked with installer tests recently, but my recollection was that we tried doing a bunch of offline stuff (including `nixes-rebuild` to reconfigure, when it doesn't require new packages) in the tests.

Edit: for example, [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix#L135-L144)
