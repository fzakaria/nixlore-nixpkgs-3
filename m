From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Thu, 03 Feb 2022 09:16:59 +0000
Message-ID: <34084.c1028769421@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1028769421
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>1. `chrome-remote-desktop` requires the system to have `~/.config/chrome-remote-desktop`. In what phase should the  `mkdir -p ~/.config/chrome-remote-desktop` command be put in [default.nix](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix)?
>2. Is it ok to put `mkdir -p ~/.config/chrome-remote-desktop` in [default.nix](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix)? I have a feeling that it is wrong because it is interacting with my home directory. Any suggestion or standard way to proceed?

Fixed by disabling program from checking  `~/.config/chrome-remote-desktop`. Not neccessary for the programe to work.

>3. The code works well with `nixpkgs.url = "github:nixos/nixpkgs/nixos-21.05"` and `nixos-21.11` in my `flake.nix` but not with `nixos-unstable`. 

It was due to recent change in `linux-pam` (#153104). Many other applications were affected by the change. I've checked that `chrome-remote-desktop` works normally with the fix #156974.
