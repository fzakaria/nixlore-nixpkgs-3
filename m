From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion package doesn't work on (non-NixOS) Linuxes
Date: Sun, 05 Aug 2018 16:47:46 +0000
Message-ID: <44434.c410532565@nixpkgs.nixlore.dev>
In-Reply-To: <44434@nixpkgs.nixlore.dev>
References: <44434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44434#issuecomment-410532565
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try adding `~/.nix-profile/share` to `XDG_DATA_DIRS` before posting, but that doesn't quite work.

```shell
[gorre@uplink kotlin-grpc]$ echo $XDG_DATA_DIRS
/home/gorre/.nix-profile/share/:/home/gorre/.local/share/flatpak/exports/share/:/var/lib/flatpak/exports/share/:/usr/local/share/:/usr/share/
```

This is an excerpt of my `.bashrc`:

```shell
# Nix Package Manager
if [ -e $HOME/.nix-profile/etc/profile.d/nix.sh ]; then source $HOME/.nix-profile/etc/profile.d/nix.sh; fi
# Completions
if [ -e $HOME/.nix-profile/etc/profile.d/bash_completion.sh ]; then source $HOME/.nix-profile/etc/profile.d/bash_completion.sh; fi
if [ -e $HOME/.nix-profile/etc/bash_completion.d/git-completion.bash ]; then source $HOME/.nix-profile/etc/bash_completion.d/git-completion.bash; fi
if [ -e $HOME/.nix-profile/share/bash-completion/completions/gradle ]; then source $HOME/.nix-profile/share/bash-completion/completions/gradle; fi
#export XDG_DATA_DIRS="$HOME/.nix-profile/share/:$XDG_DATA_DIRS"
```

In that way it works as it should be – with `export XDG_DATA_DIRS` or not.

On the other hand (which is what I was expecting to work as such), if I do this:

```shell
# Nix Package Manager
if [ -e $HOME/.nix-profile/etc/profile.d/nix.sh ]; then source $HOME/.nix-profile/etc/profile.d/nix.sh; fi
# Completions
#if [ -e $HOME/.nix-profile/etc/profile.d/bash_completion.sh ]; then source $HOME/.nix-profile/etc/profile.d/bash_completion.sh; fi
export XDG_DATA_DIRS="$HOME/.nix-profile/share/:$XDG_DATA_DIRS"
```

...nothing works. All the completion scripts inside `$HOME/.nix-profile/share/` are not applied – even if I uncomment the line with `bash_completion.sh`.
