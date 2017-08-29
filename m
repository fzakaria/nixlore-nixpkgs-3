From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AFL no longer builds
Date: Tue, 29 Aug 2017 19:40:59 +0000
Message-ID: <28712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28712
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
AFL stopped building

### Steps to reproduce
`nix-build --no-out-link -A afl`

I have bisected nixpkgs
```
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Mon Jun 26 00:43:06 2017 -0400

    cc-wrapper: Stop preWrapping
    
    This is an ugly temp hack for cross compilation, but now we have something better on the way.
    
    Bind `infixSalt` as an environment variable as it will be used in it.

:040000 040000 b3376a3e320dc681392764b20471ced360fdfd2e a3152c7179f5ed0ce1ef0e65f8b0e261fb1abb86 M	pkgs
```
Ping @Ericson2314 also cc @thoughtpolice who's listed as AFL maintainer

## Technical details
On master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28712
