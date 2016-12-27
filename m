From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gphoto2: insufficient permissions (includes workaround)
Date: Tue, 27 Dec 2016 15:22:30 +0000
Message-ID: <21420.c269339560@nixpkgs.nixlore.dev>
In-Reply-To: <21420@nixpkgs.nixlore.dev>
References: <21420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21420#issuecomment-269339560
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I see, thanks. So there's [nixos/modules/programs/adb.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/adb.nix) to define the option, and it references [pkgs/os-specific/linux/android-udev-rules](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/android-udev-rules/default.nix) which contains the rules, maintained separately from the packages in [pkgs/development/mobile/androidenv](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/mobile/androidenv).

I'll aim to put together something similar for gphoto2.
