From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hfsevents: fix build
Date: Mon, 18 Jul 2016 15:50:26 +0000
Message-ID: <17046.c233370428@nixpkgs.nixlore.dev>
In-Reply-To: <17046@nixpkgs.nixlore.dev>
References: <17046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17046#issuecomment-233370428
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like cabal2nix ignores dependencies for packages with `buildable = False`. This causes issues since the expressions are generated on a linux machine https://github.com/luite/hfsevents/blob/master/hfsevents.cabal#L23
