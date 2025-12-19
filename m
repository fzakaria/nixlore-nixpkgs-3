From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Fri, 19 Dec 2025 02:23:38 +0000
Message-ID: <24374.c3673205983@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-3673205983
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[gaelj wrote this script](https://discourse.nixos.org/t/rollback-nix-channel-or-nix-env/58747/10) to automate switching to a new generation:

```shell
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p fzf
# shellcheck shell=bash

generation=$(nixos-rebuild list-generations | awk 'NR==1 { header=$0; next } 1' | fzf --header "$(nixos-rebuild list-generations | head -n1)" | awk '{print $1}')

if [ -z "$generation" ]; then
    echo "No generation selected"
    exit 1
fi

# if current generation is selected, do nothing
if [ "$(readlink /nix/var/nix/profiles/system)" = "system-$generation-link" ]; then
    echo "Selected generation is already active"
    exit 0
fi

sudo nix-env --switch-generation "$generation" -p /nix/var/nix/profiles/system
sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch
```
