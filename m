From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tamarin-prover: install vim syntax highlighting files
Date: Sat, 31 Mar 2018 22:05:37 +0000
Message-ID: <38260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38260
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that this was tested on 13e74a838db27825c88be99b1a21fbee33aa6803
because tamarin-prover does not build on master...

###### Motivation for this change

Vim syntax highlighting files were not installed.

###### Things done

Tested as follows:
```
environment.etc.vimrc.source =
  let vimrcConfig = {
     packages.myVimPackages = {
        start = [ pkgs.tamarin-prover ];
    };
  };
  in 
  "${pkgs.vimUtils.vimrcFile vimrcConfig}";
```

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38260
base-commit: 2dfaf6992c5ab7e8dfa27d5e749c01265c553e63
