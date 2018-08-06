From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion package doesn't work on (non-NixOS) Linuxes
Date: Mon, 06 Aug 2018 02:12:15 +0000
Message-ID: <44434.c410569810@nixpkgs.nixlore.dev>
In-Reply-To: <44434@nixpkgs.nixlore.dev>
References: <44434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44434#issuecomment-410569810
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed `nix-bash-completions-0.6.6`; modified my [`.bashrc`](https://gist.github.com/x80486/a910f96a734ac2d0b52f017b8d93b913) shell script as:

```shell
# Nix Package Manager
if [ -e $HOME/.nix-profile/etc/profile.d/nix.sh ]; then source $HOME/.nix-profile/etc/profile.d/nix.sh; fi
if [ -e $HOME/.nix-profile/etc/profile.d/bash_completion.sh ]; then source $HOME/.nix-profile/etc/profile.d/bash_completion.sh; fi
export XDG_DATA_DIRS="$HOME/.nix-profile/share/:$XDG_DATA_DIRS"
```

...started a completely new shell, and now things work! It's funny because I've tried it previously and I usually keep track of all changes to (try to) revert things later on to a previous (known) state...but right now I don't know what changed. In any case, I would say everything should be fine, except for Gradle:

```shell
[gorre@uplink completions]$ pwd
/home/gorre/.nix-profile/share/bash-completion/completions
[gorre@uplink ~]$ echo $XDG_DATA_DIRS
/home/gorre/.nix-profile/share/:/home/gorre/.local/share/flatpak/exports/share/:/var/lib/flatpak/exports/share/:/usr/local/share/:/usr/share/
[gorre@uplink completions]$ ll | grep gradle
lrwxrwxrwx 1 gorre 108 Dec 31  1969 gradle -> /nix/store/7ylhrp638k8rfa7ry3k9mnr22rlyv9pa-gradle-completion-1.3.1/share/bash-completion/completions/gradle
[gorre@uplink completions]$ type _gradle
bash: type: _gradle: not found
```

Something I don't fully understand is: from where `bash_completion.sh` is reading/sourcing the completions' list? I'm saying that because when I saw that Gradle wasn't working I thought that it was reading those from `/usr/share/bash-completion/completions/`; so I backup and deleted the content of that sub-directory, but still, everything works. I also commented out `export XDG_DATA_DIRS="$HOME/.nix-profile/share/:$XDG_DATA_DIRS"`...and still, `wget`, `grep`, `nix-env`, etc., behaves as expected.

---

Also, looks like for Git, it's necessary to source manually: `$HOME/.nix-profile/etc/bash_completion.d/git-completion.bash`.
