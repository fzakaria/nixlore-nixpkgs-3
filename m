From: "dev-phnyx" <dev-phnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Tue, 11 Jan 2022 05:28:40 +0000
Message-ID: <3542.c1009612563@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-1009612563
X-GitHub-Login: dev-phnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also curious if I am performing garbage collection wrongly.
when I run `nixos-rebuild boot` it correctly creates a new boot menu option for the latest generation and retains all older generations.

I was expecting that `nix-collect-garbage -d` would clean up the store and remove older generations in the boot menu. But while it does clean up the store, the older generations still appear in the boot menu but error with kernel panic if I try to boot into them. I've tried the directions @Skyfold provided too and they definitely worked, but I too feel its quite a confusing way to clean up the grub menu. Maybe since systemd-boot is the official/main boot method, grub is not properly catered for currently with `nix-collect-garbage`?
