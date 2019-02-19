From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't use `encoding-io` in `ghcWithPackages`
Date: Tue, 19 Feb 2019 15:59:18 +0000
Message-ID: <55854.c465191658@nixpkgs.nixlore.dev>
In-Reply-To: <55854@nixpkgs.nixlore.dev>
References: <55854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55854#issuecomment-465191658
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jailbreaking, i.e.
`nix-shell -p "haskell.packages.ghc863.ghcWithPackages (ps: with ps; [ (haskell.lib.doJailbreak encoding-io) ])"`
works for me.

The code probably works, but doesn't look like its actively maintained.
Still you can try file an [upstream](https://github.com/TerrorJack/encoding-io) issue.
