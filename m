From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New Haskell package: yesod-markdown
Date: Tue, 13 Jan 2015 17:59:47 +0000
Message-ID: <5679.c69788726@nixpkgs.nixlore.dev>
In-Reply-To: <5679@nixpkgs.nixlore.dev>
References: <5679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5679#issuecomment-69788726
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is a fundamental incompatibility with how Cabal and Nix are managing licenses, if this is the type of licenses in a Cabal file https://github.com/haskell/cabal/blob/ea8735aafc301b3726a3c959130cb20441b38461/Cabal/Distribution/Simple/GHC/IPI642.hs#L79 . It seems better to use cabal2nix without manual intervention and address this incompatibility separately.
