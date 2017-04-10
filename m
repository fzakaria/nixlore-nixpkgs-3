From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Mon, 10 Apr 2017 16:40:59 +0000
Message-ID: <15162.c293007147@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-293007147
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vitvakatu here you go!

[NixOS minimal](https://drive.google.com/file/d/0B-yQmmH9hnfecjF2OUt0WFhFX1E/view?usp=sharing) (330M)
```
$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix
$ sha256sum nixos-17.03.git.12a3947-x86_64-linux.iso
fc762c9f94f0ca1ae48c9ccf0de9935b34503e7991191bcaf4b389adad338b75  nixos-17.03.git.12a3947-x86_64-linux.iso
```

[NixOS graphical KDE](https://drive.google.com/file/d/0B-yQmmH9hnfeb0oxNHpzeWZqMGM/view?usp=sharing) (806M)
```
$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-kde.nix
$ sha256sum nixos-17.03.git.12a3947-x86_64-linux.iso
b564729a25dc92df2113324422820e7efe7f2cc47a33182c71379f25710d1c63  nixos-17.03.git.12a3947-x86_64-linux.iso
```

Built from https://github.com/rasendubi/nixpkgs/tree/nixos-broadcom-sta, `nixos` directory.
