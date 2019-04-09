From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX fonts not found
Date: Tue, 09 Apr 2019 09:53:11 +0000
Message-ID: <38562.c481184168@nixpkgs.nixlore.dev>
In-Reply-To: <38562@nixpkgs.nixlore.dev>
References: <38562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38562#issuecomment-481184168
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this will help. I've recently run into `missing font` when try building google haskell training [slides](https://github.com/wizzup/haskell-trainings/blob/master/default.nix)

I solve my problem by fetch the missing fonts and using `FONTCONFIG_FILE = makeFontsConf`

In your case `lato` font seem to [available](https://nixos.org/nixos/packages.html#lato+font) in `nixpkgs` already maybe adding as `buildInputs` could enought.
