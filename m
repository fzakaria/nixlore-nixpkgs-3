From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHC add man pages
Date: Wed, 28 Dec 2016 12:26:33 +0000
Message-ID: <21434.c269470416@nixpkgs.nixlore.dev>
In-Reply-To: <21434@nixpkgs.nixlore.dev>
References: <21434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21434#issuecomment-269470416
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch doesn't seem to work (for ghc 8.0.1). I just looked at `ghc` in revision
fd42555d32dad10cea70d09fbccc07ce6477919c of `haskell-updates`, and there's no man page:

~~~
$ nix-build --no-out-link "<nixpkgs>" -A ghc
/nix/store/92i3gzgmrr8whpmln9i81xdzsbcx4pa5-ghc-8.0.1
$ tree /nix/store/92i3gzgmrr8whpmln9i81xdzsbcx4pa5-ghc-8.0.1/share/
/nix/store/92i3gzgmrr8whpmln9i81xdzsbcx4pa5-ghc-8.0.1/share/
└── bash-completion
    └── completions
        └── ghc

2 directories, 1 file
~~~
