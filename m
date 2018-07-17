From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils and gcc manpages hidden by wrappers
Date: Tue, 17 Jul 2018 19:35:39 +0000
Message-ID: <43547.c405701974@nixpkgs.nixlore.dev>
In-Reply-To: <43547@nixpkgs.nixlore.dev>
References: <43547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43547#issuecomment-405701974
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to only propagate man pages via `propagated-user-env-packages`:
https://github.com/NixOS/nixpkgs/blob/bf2a009380ab57f647f4c2e4cc531721aaa32847/pkgs/build-support/cc-wrapper/default.nix#L261-L269

This has the problem of only working when you actually install it into a profile, see https://github.com/NixOS/nixpkgs/issues/43049.

The fix would be to add something like

```bash
ln -s ${cc.man}/share $man
```
