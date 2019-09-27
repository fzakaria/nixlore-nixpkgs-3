From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing LibLUV dependency for most recent neovim versions
Date: Fri, 27 Sep 2019 06:32:29 +0000
Message-ID: <64400.c535808119@nixpkgs.nixlore.dev>
In-Reply-To: <64400@nixpkgs.nixlore.dev>
References: <64400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64400#issuecomment-535808119
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @gloaming, you've eventually helped me to find the problem - my channels were'nt updated enough and that's why `lua.pkgs.luv.libluv` gave me a missing attribute error.

I've also workaround any other issues with a much simpler `shell.nix`:
```nix
with import <nixpkgs> {};
pkgs.mkShell rec {
  cmakeFlags = neovim-unwrapped.cmakeFlags;
  buildInputs = neovim-unwrapped.buildInputs ++ neovim-unwrapped.nativeBuildInputs;
}
```
Anyway, to conclude, I don't experience any other issues related to luv so as I said before, I think this issue can be closed.
