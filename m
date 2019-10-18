From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell mkDerivation env attribute sucks in the source
Date: Fri, 18 Oct 2019 15:01:16 +0000
Message-ID: <51079.c543786494@nixpkgs.nixlore.dev>
In-Reply-To: <51079@nixpkgs.nixlore.dev>
References: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079#issuecomment-543786494
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Not totally sure, but it *seems* fixed:

```nix
(with import (fetchTarball channel:nixos-19.09) {}; haskellPackages.mkDerivation {
  pname = "foo";
  version = "1";
  license = null;
  src = ./foobarbazbar; 
}).env
```

```bash
$ mkdir ./foobarbazbar
$ nix-shell foo.nix --run :
$ find /nix/store -maxdepth 1 -name "*-foobarbazbar"
```

The `find` command generates no output, implying no directory named `foobarbazbar` was sucked in. Not sure if this is comprehensive or not.
