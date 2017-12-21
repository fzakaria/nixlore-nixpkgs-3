From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.dat: init at 13.9.2
Date: Thu, 21 Dec 2017 12:47:38 +0000
Message-ID: <32939.c353342339@nixpkgs.nixlore.dev>
In-Reply-To: <32939@nixpkgs.nixlore.dev>
References: <32939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32939#issuecomment-353342339
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the generate.sh should have its node2nix pinned to a particular version, otherwise generations create different artifacts and makes it different to PR new packages.

```
#! nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -i bash -p nodePackages.node2nix
```

I had to do the above in order to get 1.5.0.
