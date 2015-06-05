From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel-config: Enable framebuffer console for BIOS systems & /proc/config.gz for ARM
Date: Fri, 05 Jun 2015 02:19:22 +0000
Message-ID: <8173.c109133709@nixpkgs.nixlore.dev>
In-Reply-To: <8173@nixpkgs.nixlore.dev>
References: <8173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8173#issuecomment-109133709
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused, the `FRAMEBUFFER_CONSOLE` change doesn't seem related to this bug at all (we don't even use grub on EFI). I'm not hugely attached to keeping fbcon modular, but in general we try for as modular a kernel as possible and it's not clear how this improves things.

Similarly, can't we just load the vesa module on non-efi?

:+1: on the IKCONFIG
