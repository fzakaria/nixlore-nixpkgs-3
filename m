From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Thu, 23 Jan 2014 07:33:17 +0000
Message-ID: <1375.c33102770@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-33102770
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting this started.  namecoin wouldn't compile; I fixed it in falsifian/nixpkgs@90a6c3c6118be429e601e9b5243b53fd1cd1f7ea , so please consider adding that to the pull request.  (I only compiled it; I didn't try running it.)

I started to implement @the-kenny's suggestion about putting litecoin in litecoin.nix etc, but it quickly got ugly, because I wanted to pass a lot of arguments to many import commands.  Maybe there is a nice way that I do not know about.

Why not follow @offlinehacker's method for now, and if a particular altcoin diverges too much from bitcoin, just give it a fresh file that doesn't reference the main one?  The expressions are simple enough.
