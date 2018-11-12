From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Mon, 12 Nov 2018 23:26:37 +0000
Message-ID: <50231.c438067850@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-438067850
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, here I have a thing for people to try.

`NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/19fc6daa537.tar.gz nix-build -E 'with import <nixpkgs> {}; python27Packages.pyopenssl' --check`

fails for me, but leaving away `--check` downloads it from cache.nixos.org.

Can anybody try whether they can reproduce that?
