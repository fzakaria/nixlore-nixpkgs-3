From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: python: pandas 0.17.1 broken on darwin (sandbox)
Date: Sun, 27 Nov 2016 23:56:06 +0000
Message-ID: <11623.c263157453@nixpkgs.nixlore.dev>
In-Reply-To: <11623@nixpkgs.nixlore.dev>
References: <11623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11623#issuecomment-263157453
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken, because
```
nix-shell '<nixpkgs>' -A pythonPackages.pandas --run "locale -a" --pure
```
yields `locale: command not found`. I couldn't actually find `locale` in darwin-nixpkgs. Is there none?
@copumpkin: Is this the missing `locale` command? https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix#L12
