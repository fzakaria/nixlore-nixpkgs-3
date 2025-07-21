From: "dami2" <dami2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Mon, 21 Jul 2025 14:07:35 +0000
Message-ID: <23926.c3096935067@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-3096935067
X-GitHub-Login: dami2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, after doing `sudo nix-collect-garbage --delete-old` the `/boot` partition was left untouched
BUT then a final `sudo nixos-rebuild switch` **did indeed clean** it
```sh
nixos-version
25.11pre832220.c87b95e25065 (Xantusia)
```
```sh
# before
sudo du -h /boot
140K    /boot/EFI/systemd
140K    /boot/EFI/BOOT
4.0K    /boot/EFI/Linux
4.0K    /boot/EFI/nixos/.extra-files
584M    /boot/EFI/nixos
585M    /boot/EFI #<-- not its almost full (600) not completely full
448K    /boot/loader/entries
464K    /boot/loader
585M    /boot

# after
 sudo du -h /boot
140K    /boot/EFI/systemd
140K    /boot/EFI/BOOT
4.0K    /boot/EFI/Linux
4.0K    /boot/EFI/nixos/.extra-files
24M     /boot/EFI/nixos
24M     /boot/EFI
20K     /boot/loader/entries
36K     /boot/loader
24M     /boot
```
