From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack2nix build fails
Date: Sat, 22 Dec 2018 05:48:04 +0000
Message-ID: <52652.c449547345@nixpkgs.nixlore.dev>
In-Reply-To: <52652@nixpkgs.nixlore.dev>
References: <52652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52652#issuecomment-449547345
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be caused by `stack2nix` depending on `stack`, which uses a newer version of `Cabal`.

I'm not sure of a good way around this, other than using the `default.nix` file to build `stack2nix` as provided in the `stack2nix` repo:

https://github.com/input-output-hk/stack2nix/blob/master/default.nix

There are also a couple PRs about removing the failure associated with depending on multiple versions of a package:

https://github.com/NixOS/nixpkgs/pull/51971
https://github.com/NixOS/nixpkgs/pull/52257
