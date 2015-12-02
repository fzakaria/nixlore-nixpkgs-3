From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python spyder: 2.3.7 -> 2.3.8
Date: Wed, 02 Dec 2015 12:22:30 +0000
Message-ID: <11389.c161276197@nixpkgs.nixlore.dev>
In-Reply-To: <11389@nixpkgs.nixlore.dev>
References: <11389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11389#issuecomment-161276197
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar http://hydra.nixos.org/build/28408310/nixlog/2/raw

```
unpacking sources
unpacking source archive /nix/store/xfa7ii0fflb2cbqz0cdj65c22j783c6w-spyder-2.3.8.zip
source root is spyder-2.3.8
patching sources
configuring
building
WARNING: unable to build documentation because Sphinx is not installed
usage: nix_run_setup.py [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: nix_run_setup.py --help [cmd1 cmd2 ...]
   or: nix_run_setup.py --help-commands
   or: nix_run_setup.py cmd --help

error: invalid command 'bdist_wheel'
builder for ‘/nix/store/shw2ishdn56klvxlab6xq62gz2azwgfm-spyder-2.3.8.drv’ failed with exit code 1
```

If I am correct it fails because wheels are not supported by Spyder (will come with 3.0).
I guess we're just lucky it does work with 2.7.

Request for wheels support: https://github.com/spyder-ide/spyder/issues/2574
Merged: https://github.com/spyder-ide/spyder/pull/2774
