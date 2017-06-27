From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxappearance unable to save gtk2 settings
Date: Tue, 27 Jun 2017 19:40:27 +0000
Message-ID: <26909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26909
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

lxappearance 0.6.3 is no longer able to save gtk2 settings. This is a regression from 0.6.2.

### Steps to reproduce

1. Install (`nix-env -iA nixos.lxappearance`) and lauch lxappearance.
2. Change any of the settings and save them.
3. Observe that `~/.gtkrc-2.0` file doesn't change or doesn't get created if it didn't already exist.

## Technical details

[Relevant upstream commit](https://git.lxde.org/gitweb/?p=lxde/lxappearance.git;a=commitdiff;h=eae3cfa1e6b56288c7ec49a3f06f151b08aba9f2)
Prior to that commit that's included starting with 0.6.3 release lxappearance.would always save gtk2 settings in `~/.gtkrc-2.0` file. This new commit implements different logic that decides where to save the settings based on result of `gtk_rc_get_default_files` function. To my understanding the logic goes as follows:

- obtains a list of settings files via function mentioned above
- iterate all of them trying the find the first item which prefix is `$HOME`
- if no such item exists fallback to `~/.gtkrc-2.0`

As for `gtk_rc_get_default_files` itself it will return the following paths:

- if `$GTK2_RC_FILES` env variable is set return paths in that variable
- otherwise return a set of the following:
  - `GTK_DATA_PREFIX/share/gtk-2.0/gtkrc`
  - for each path in `$XDG_CONFIG_DIRS` `$path/gtk-2.0/gtkrc`
  - `$HOME/.gtkrc-2.0`

Due to the order in which those are considered the first matching item will be the one residing under `$HOME/.nix-profile` coming from `$XDG_CONFIG_DIRS`, and since it is on a filesystem that's mounted read-only updating settings will fail:

```
$ echo $XDG_CONFIG_DIRS
/home/pbogdan/.nix-profile/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
```

The question now is - could this be considered an upstream bug? Should lxappearance perhaps collect _all_ of the paths under `$HOME` and try writing to those until one succeeds? Since `$HOME/.gtkrc-2.0` is already included in the set returned from `gtk_rc_get_default_files` that would likely work, and wouldn't necessitate a need for the fallback behavior.
Or could this be considered a nix specific bug that would require us to create a patch that filters out `~/.nix-profile` when considering where to save the settings?

* system / packages version: 17.03 @ 9b948ea439
* Nix version: 1.11.11
* Sandboxing enabled: nope

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26909
