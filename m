From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 03 Aug 2020 20:40:08 +0000
Message-ID: <63720.c668230820@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-668230820
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@goldranks In case it helps you, I achieved a successful install with USB boot this weekend using the following process:

- Put 64-bit Pi OS on an SD and on a USB disk
- Booted from SD, updated the package list, and ran the eeoprom updater
- Booted from USB disk, with SD removed
- Installed Nix on top of Pi OS, cloned the nixpkgs tree
- Built the SD image from the nixpkgs master branch (after increasing the boot partition size, and applying the fix in https://github.com/NixOS/nixpkgs/pull/93824) -- obviously this takes a few hours
- Put that SD image on a USB disk, and booted into NixOS from that
