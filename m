From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-webui 0.14.1
Date: Mon, 28 Dec 2026 22:05:54 +0000
Message-ID: <607338.c8165807624@nixpkgs.nixlore.dev>
In-Reply-To: <607338@nixpkgs.nixlore.dev>
References: <607338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607338#issuecomment-8165807624
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Then you must extract a reproducer from your setup and paste it here.
> 
> How do i do that o.O

Something like `NIXPKGS_ALLOW_UNFREE=1 nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/6aa7b2cef3e53e8098d6f01a7dc8f54b350f4957.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = [ YOUR_STUFF ]; }; in pkgs.open-webui'`

(This is based on the issue template.)
