From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin's locale
Date: Sun, 15 Oct 2017 16:08:25 +0000
Message-ID: <30441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30441
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While packaging `pipenv` I realized it was affected the same issue as [this one](https://github.com/NixOS/nixpkgs/issues/11623)... I found a simple fix could've been to create a small binary with an hardcoded UTF8 encoding. (not a good thing to hardcode, but could be useful for non-configurable software)

I then stumbled upon this issue: https://github.com/NixOS/nixpkgs/issues/30440
but creating a shell script was not enough, since for `pipenv`'s vendored `click` the `locale` command has to be `exec`able.

I then came up with this:
```nix
localeHack = pkgs.runCommandCC "locale" {
        source = ''
           #include <stdio.h>
           int main(){
             printf("en_US.UTF-8");
             return 0;
           }
        '';
        buildInputs = [ pkgs.gcc ];
      } ''
        mkdir -p "$out/bin"
        echo "$source" | gcc -Wall -o "$out/bin/$name" -xc -
      '';
```
(`localeHack` can then be added to the `buildInputs`)

Unfortunately, I realized that it was then not enough, and the proper fix for `pipenv` is to change the `LC_ALL`, but since it might be useful to package other software, I'd still want to note this solution somewhere... maybe we could also package it before we'll actually need it? (or is something similar to it already present in nixpkg?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30441
