From: "dmalikov" <dmalikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: support hdevtools in haskellng infrastructure
Date: Mon, 04 May 2015 16:22:18 +0000
Message-ID: <7695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7695
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a [paragraph "Local use via myEnvFun" at "Haskell" page](https://nixos.org/wiki/Haskell#Local_use_via_myEnvFun) describing so-called `myEnvFun` flow and how it could be used for building an isolated development environment with bunch of utilities like `hdevtools` and some others.

Despite the fact that there should be `pkgs.haskellPackages.ghcWithPackagesOld` used instead of `pkgs.haskellPackages.ghcWithPackages`, this method have been working properly providing adequate environment for tools like `hdevtools`.

There is [a comment at the page added](https://nixos.org/w/index.php?title=Haskell&diff=24023&oldid=24000) by Goibhniu at February 28th saying "Warning: this is outdated. It is recommended to use nix-shell instead of myEnvFun". And this comment seems to be very legit, because in this new infrastructure `hdevtools` [doesn't see any installed modules any more](https://gist.githubusercontent.com/dmalikov/8baef56b0e599037d454/raw/adcc78e9f1ecccb1ba937c717b22cdb94d7d0790/gistfile1.txt).

How to use hdevtools in haskellng infrastructure? If there is a solution, the documentation should be updated.

cc @peti : could you please shed some light on it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7695
