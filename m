From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the difference with install nixpkgs.xxx and nixpkgs.haskellPackages.xxx
Date: Mon, 18 May 2020 10:02:04 +0000
Message-ID: <88042.c630080329@nixpkgs.nixlore.dev>
In-Reply-To: <88042@nixpkgs.nixlore.dev>
References: <88042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88042#issuecomment-630080329
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clue is in `pkgs/top-level/all-packages.nix`:
```
hlint = haskell.lib.justStaticExecutables haskellPackages.hlint;
```
The `haskellPackages.xxxx` also have some (intermediate) build results, which are removed by `haskell.lib.justStaticExecutables`.
