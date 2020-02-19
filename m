From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.amqp-utils: fix amqp-0.19 dependency
Date: Wed, 19 Feb 2020 07:59:51 +0000
Message-ID: <80509.c588085051@nixpkgs.nixlore.dev>
In-Reply-To: <80509@nixpkgs.nixlore.dev>
References: <80509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80509#issuecomment-588085051
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woffs Thanks for sending this fix.

`amqp` actually looks like it will get bumped to 0.19 for the upcoming LTS-15, which should mean that you don't have to override `amqp`:

https://github.com/NixOS/nixpkgs/pull/79819

Can you rebase this on `haskell-updates` and remove the override?

Also, for future reference, the `hackage-packages.nix` file is generated automatically, so please don't edit it.
