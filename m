From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: change serial bit rate to 115200
Date: Thu, 28 Mar 2019 11:02:35 +0000
Message-ID: <58196.c477548646@nixpkgs.nixlore.dev>
In-Reply-To: <58196@nixpkgs.nixlore.dev>
References: <58196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58196#issuecomment-477548646
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by:
1. building an image:
  ```nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix```
2. copying it to a USB stick
3. booting that USB stick on a machine
4. observed that syslinux was available over serial at 115200n8
