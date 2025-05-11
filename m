From: "spearman" <spearman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synaptics touchpad enabled even though I explicitly configured it not to be
Date: Sun, 11 May 2025 13:10:47 +0000
Message-ID: <19560.c2869845927@nixpkgs.nixlore.dev>
In-Reply-To: <19560@nixpkgs.nixlore.dev>
References: <19560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19560#issuecomment-2869845927
X-GitHub-Login: spearman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the configs I tried with libinput or synaptics worked.

I tried adding an inputClassSection config like this:
```
services.libinput.enable = true;
services.xserver.inputClassSections = [
  ''
  Section "InputClass"
    Identifier "disable touchpad"
    MatchProduct "SynPS/2 Synaptics TouchPad"
    MatchIsTouchpad "on"
    Option "Ignore" "true"
  EndSection
  ''
];
```
but it doesn't get appended to libinput.conf

I ended up up using what @fruit-in suggested above, adding `xinput disable` command to `displayManager.sessionCommands`:
```
${pkgs.xorg.xinput}/bin/xinput disable 'SynPS/2 Synaptics TouchPad'
```

It would be nice if there was an option to disable libinput.touchpad since there are now other configs:
https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=libinput.touchpad
