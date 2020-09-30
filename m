From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation over serial via syslinux is unecessarily fiddly
Date: Wed, 30 Sep 2020 01:19:03 +0000
Message-ID: <58198.c701102994@nixpkgs.nixlore.dev>
In-Reply-To: <58198@nixpkgs.nixlore.dev>
References: <58198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58198#issuecomment-701102994
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I think just spawning a getty on the serial console after boot would be fine for my use case.

FWIW, I think the installer already does this. You just have to sit through a blank Linux boot process. If the boot succeeds, getty should open on the serial console. If the boot fails, getty won't get chance and it's hard to diagnose the boot failure since the Linux boot doesn't write to the serial console (that's what https://github.com/NixOS/nixpkgs/pull/91086 aims to fix).
