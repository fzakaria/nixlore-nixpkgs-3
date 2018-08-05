From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion package doesn't work on (non-NixOS) Linuxes
Date: Sun, 05 Aug 2018 22:25:42 +0000
Message-ID: <44434.c410553004@nixpkgs.nixlore.dev>
In-Reply-To: <44434@nixpkgs.nixlore.dev>
References: <44434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44434#issuecomment-410553004
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of packages come with bash completion bundled, which in Arch's case will be installed in `/usr/share/bash-completion/completions`, regardless of bash-completion being installed or not.

No idea what the problem is really, but here's some troubleshooting steps to try with `$HOME/.nix-profile/etc/profile.d/bash_completion.sh` sourced and xdg_data_dirs set:

1. Check if you're getting completion for eg. `wget`. If so bash-completion is at least in somewhat working order
- Check if any commands listed in `/usr/share/bash-completion/completions` gives you proper completion.
- Check `type _gradle` after having attempted completion with gradle once. If you're getting some bash code as output it means bash-completion sets things up properly, but there's something wrong with the gradle completion
- Install some other bash completion script (eg. `nix-bash-completions`) with nix-env and check if that works

If nothing of the above works you can try setting up bash-completion from pacman  (if you haven't already tried that).

If things doesn't work then I would take look at `.bashrc` and see if you're eg. unsetting some option bash-completion expects to be on. A quick way to troubleshot this is sourcing `bash_completion.sh` at the bottom of your bashrc.
