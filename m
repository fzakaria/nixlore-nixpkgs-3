From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reconfiguring Nixos creates unbootable generation
Date: Sat, 04 Mar 2017 06:04:43 +0000
Message-ID: <23467.c284130838@nixpkgs.nixlore.dev>
In-Reply-To: <23467@nixpkgs.nixlore.dev>
References: <23467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23467#issuecomment-284130838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it. /boot is a mess, for some reason at some point my system changed where it was storing entry changes, not in /boot, but in /boot/EFI, meaning there was a /boot/EFI/EFI. Updated this manually in hardware configuration, and modified the generation entry config file to point to nixos/<whatever> instead of /eft/nixos/<whatever> and it works.

Don't know if this is an issue with Nixos or me messing up something, so I'll just close it and assume user error.
