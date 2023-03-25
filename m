From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation: xxx-config binaries
Date: Sat, 25 Mar 2023 19:43:56 +0000
Message-ID: <51176.c1483906663@nixpkgs.nixlore.dev>
In-Reply-To: <51176@nixpkgs.nixlore.dev>
References: <51176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51176#issuecomment-1483906663
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in https://github.com/NixOS/nixpkgs/pull/222227
i did
```nix
  postPatch = ''
    substituteInPlace Makefile \
      --replace 'PCRE_CONFIG = $(shell which pcre-config)' 'PCRE_CONFIG = $(PKG_CONFIG) libpcre'
  '';
```
and it works well, just gotta make sure that the options PCRE_CONFIG is called with are available in pkg-config
