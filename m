From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell cabal multiple versions of same package
Date: Fri, 06 Mar 2020 11:38:55 +0000
Message-ID: <81889.c595730459@nixpkgs.nixlore.dev>
In-Reply-To: <81889@nixpkgs.nixlore.dev>
References: <81889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81889#issuecomment-595730459
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also from my ubuntu machine:

```
sundials@sundials:~/nix-reverse-deps-of-haskell-package$ nix-store --query --tree $(nix-instantiate -I nixpkgs=https://github.com/NixOS/nixpkgs/archi\
ve/19.09.tar.gz minimal.nix) | grep math-functions
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
    |   |   |   |   |   |       |   |   +---/nix/store/qbnwiwl3vzr0cpx0jjiq7harbbkhvsg7-math-functions-0.3.1.0.drv
    |   |   |   |   |   |       |   |       +---/nix/store/giyr5blmcdly7kpc2ifd99qv4m7q7n9a-math-functions-0.3.1.0.tar.gz.drv
    |   |   +---/nix/store/g5r8c2i6hy9h3ag3cl2brv051acb2izv-math-functions-0.3.1.0.drv
    |   |       +---/nix/store/giyr5blmcdly7kpc2ifd99qv4m7q7n9a-math-functions-0.3.1.0.tar.gz.drv [...]
    +---/nix/store/g5r8c2i6hy9h3ag3cl2brv051acb2izv-math-functions-0.3.1.0.drv [...]
```
