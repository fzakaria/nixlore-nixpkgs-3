From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid
Date: Thu, 18 Jan 2018 18:05:16 +0000
Message-ID: <33990.c358731333@nixpkgs.nixlore.dev>
In-Reply-To: <33990@nixpkgs.nixlore.dev>
References: <33990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33990#issuecomment-358731333
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced it with Ubuntu 14.04 image. So nix is pretty coherent in its errors.
This is very bad for me, it means that there's *no way* to install nixos on my server anymore.

`tree -a /mnt` (before):

```
/mnt/
|-- boot
|-- etc
|   `-- nixos
|       |-- configuration.nix
|       |-- hardware-configuration.nix
|       `-- users.nix
`-- home
```

`nixos-install`: http://lpaste.net/3012850413465501696

`tree -a /mnt` (after): https://framadrop.org/r/7CSnUlbUbG#7PCZDqOGYZVtUwoPsPxZdkE1Sx3DCphnRH09pMmfl+c=

`strace` of the `nixos-install`: https://framadrop.org/r/jO4TCuUDfM#mGO+o5Xi3Ngd4ACVTHpSxBo5P8H4ODyW8dX9qtO23DM=
