From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Tue, 01 Feb 2022 18:36:17 +0000
Message-ID: <34084.c1027162668@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1027162668
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>1. `chrome-remote-desktop` requires the system to have `~/.config/chrome-remote-desktop`. In what phase should the  `mkdir -p ~/.config/chrome-remote-desktop` command be put in [default.nix](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix)?
> 2. Is it ok to put `mkdir -p ~/.config/chrome-remote-desktop` in [default.nix](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed#file-default-nix)? I have a feeling that it is wrong because it is interacting with my home directory. Any suggestion or standard way to proceed?

Applications are typically responsible for creating their user configuration directories. Nix builds are run in sandbox so they cannot really write to user’s directory. It would be completely against the goals of Nix since it would no longer be reproducible.

> 3. The code works well with `nixpkgs.url = "github:nixos/nixpkgs/nixos-21.05"` and `nixos-21.11` in my `flake.nix` but not with `nixos-unstable`. With `nixos-unstable`, symptoms are as follows.
>    The `chrome-remote-desktop` service runs well on my laptop since the setting of device name and password works well as the below picture.

You would typically start by trying to enable the application’s debugging facilities.

I would not really recommend mixing libraries from different versions of Nixpkgs. While it may work in most cases, there can be subtle rough edges (e.g. caused by desktop platform libraries using dynamically loaded modules with different ABI), which are not worth the hassle when you can trivially avoid them by using the same versions of libraries as on your system.
