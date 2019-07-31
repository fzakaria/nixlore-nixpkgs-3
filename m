From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/undervolt: fixes ExecStart formatting
Date: Wed, 31 Jul 2019 07:40:10 +0000
Message-ID: <63777.c516735603@nixpkgs.nixlore.dev>
In-Reply-To: <63777@nixpkgs.nixlore.dev>
References: <63777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63777#issuecomment-516735603
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is my first PR, so not sure if I did some of the testing stuff correctly. nix-shell -p nix-review --run "nix-review rev undervolt-fix" reported "Nothing changed" for example.

@zmlww Welcome! `nix-review` only tests changes to _packages_, but the change here is to a NixOS module. The module depends on the package, but not the other way around, so there's nothing for `nix-review` to check.
