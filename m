From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing source dependencies lead to shadowed dependency error
Date: Mon, 23 Jul 2018 07:58:15 +0000
Message-ID: <44001.c406972714@nixpkgs.nixlore.dev>
In-Reply-To: <44001@nixpkgs.nixlore.dev>
References: <44001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44001#issuecomment-406972714
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because of the `.ghc.environment.*` files that `cabal` generates. If you remove those files, or filter them from Nix, I believe this error will go away.
