From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Wed, 17 Jul 2019 13:48:26 +0000
Message-ID: <37857.c512262287@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-512262287
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cx405 Thanks for the reply!

Let me explain a bit more. I just reused your device uri as an example. Here is what I have:

```
hardware.sane.enable = true;
hardware.sane.extraBackends = with pkgs; [ hplipWithPlugin ];
...
services.printing.enable = true;
services.printing.drivers = with pkgs; [ hplip ];  #user must be in "lp" group
...
networking.firewall.enable = false;
...
users.extraUsers.codedmart.extraGroups = 
[ "audio" "disk" "docker"  "lp" "messagebus" "networkmanager" "scanner" "systemd-journal" "video" "wheel"];
```
And if I run `$ groups`:
```
[~]-> groups
users wheel messagebus disk audio lp video networkmanager scanner systemd-journal
```
Yet running `scanimage`:
```
[~]-> scanimage -L
device `v4l:/dev/video0' is a Noname Apple Facetime HD virtual device
```
My HP is a Photosmart C4795. I can ping it and printing works fine. It is at 192.168.1.172. The only way I have gotten it to work is by passing the device uri directly to simple-scan/xsane. It is not detected otherwise by scanimage or anything else so far as I can tell. Not sure what else I am missing, but having to pass the device uri directly doesn't seem right since I have had no problems with this scanner in Ubuntu/Gentoo/Arch/Void.
