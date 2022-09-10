From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Sat, 10 Sep 2022 12:35:08 +0000
Message-ID: <71300.c1242719388@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-1242719388
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, related PR to [neovim/unibilium](https://github.com/neovim/unibilium) that caused this issue: [neovim/unibilium#12](https://github.com/neovim/unibilium/pull/12)
> 
> It seems to me the version shipped with NixOS is from [mauke/unibilium](https://github.com/mauke/unibilium) as shown by https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/unibilium/default.nix.

I had a similar problem where `TERMINFO_DIRS` had a invalid entry, at some point `~/.local/share/flatpak/exports` became a profile on my system, and the profile link was to a file, not a directory. Mentioned PR led neovim stop searching further after that, falling back to `builtin_ansi` with otherwise correct `$TERM` and `infocmp` finding the terminfo.
