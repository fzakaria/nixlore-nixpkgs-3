From: "palmeida" <palmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Sun, 18 Feb 2018 19:23:13 +0000
Message-ID: <7406.c366540248@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-366540248
X-GitHub-Login: palmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This issue was solved by adding the grub.useOsProber option, but this page was one of the first Google hits when I was looking for information on how to do it from the other OS, so I'll leave this here in case it's useful. )

In Debian, none of the os-prober tests detect NixOS, but linux-boot-prober works fine (version 1.76 of the os-prober package on Debian Stretch). To make os-prober detect NixOS and get the short and long name, I dropped an 85nixos file in /usr/lib/os-probes/mounted/ , with the following contents:
```
#!/bin/sh
# Test for NixOS Linux distribution.
set -e

. /usr/share/os-prober/common.sh

partition="$1"
dir="$2"
type="$3"

file="$dir/etc/nixos/configuration.nix"
if [ ! -e "$file" ]; then
        exit 1
fi

version=$(awk '/system.stateVersion/{print $2}' FS=\" "$file") 
if [ -z "$version" ]; then
        version="Unknown version"
fi
short="NixOS"
long="$(printf "NixOS (%s)\n" "$version")"
label="$(count_next_label "$short")"
result "$partition:$long:$label:linux"
exit 0
```
Afterwards, `update-grub` and `grub-install` created the NixOS entries.
