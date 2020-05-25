From: "chrisanthropic" <chrisanthropic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 25 May 2020 00:23:26 +0000
Message-ID: <63720.c633322705@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-633322705
X-GitHub-Login: chrisanthropic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks all, I've just started playing with Nixos and was able to get it working on my Raspberry Pi 4b using this process: https://gist.github.com/chrisanthropic/2e6d3645f20da8fd4c1f122113f89c06

The short version is:
- use @Robertof repo to build an image with my ssh key
- ssh in, run `nixos-generate-config`
- tweak the `configuration.nix` to: 
  - boot on pi (gaelon's settings from above)
  - add my non-root user & ssh key
  - enable sshd
- run `nixos-rebuild switch`
- run `passwd` so my user can use `sudo` when I log in
- reboot

all of my settings persist between reboots

Thanks everyone for helping me get this working!
