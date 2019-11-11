From: "ScarletHg" <ScarletHg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 11 Nov 2019 15:28:59 +0000
Message-ID: <63720.c552490873@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-552490873
X-GitHub-Login: ScarletHg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>My main issue being that it always boots as if it was a fresh sd-card install (nixos-rebuild switch after that and back on my feet to my latest generation). I guess it's because the boot files are not updating during the generation switch (I am not sure whether i am at fault or not here).

I have run into this issue before with a new image! I resolved this by explicitly mounting the “firmware” partition as `/boot` in my configuration, and re-switching twice (I don't recall why twice but once was not enough for some reason in my specific case).

There might be more that I did but I recall the issue in my case being that due to the faulty mounts, Nix was writing bootloader information to a `/boot` folder on the main partition, while the Pi firmware was reading from the boot/firmware partition. The missed connection there between Nix and the Pi firmware caused the Pi to always boot as fresh no matter how many times I ran the rebuild.
