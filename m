From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh option 'interactiveShellInit' not respecting set value
Date: Mon, 17 Apr 2017 00:48:34 +0000
Message-ID: <24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24963
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have set `programs.zsh.interactiveShellInit` to a block of shell script In order to set a few environment variables. I've also set `programs.zsh.promptInit = "";` For some reason the system seems to be appending some more configuration to the end of my settings.

For example, I've explicitly set my `$HISTFILE` variable and it is being overridden by the system. I looked in the /etc/zshrc file and it looks like the settings I have set are there, but there is additional settings below my settings. So it looks like:
```
<my settings from programs.zsh.interactiveShellInit>

<additional settings>

```
Since I have set `programs.zsh.interactiveShellInit` shouldn't all that is in that configuration file be what I have set it to? Looking at [the zsh.nix file](https://github.com/NixOS/nixpkgs/blob/release-17.03/nixos/modules/programs/zsh/zsh.nix) it seems like the only thing in that file should be what I have set `programs.zsh.interactiveShellInit` to. Am I missing something? Could it be something to do with an `environment.etc` option?

### Steps to reproduce

Set   `programs.zsh.interactiveShellInit = ''<zsh options>"`

## Technical details

* System: (NixOS: 17.03.928.69d9061908 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.928.69d9061908")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24963
