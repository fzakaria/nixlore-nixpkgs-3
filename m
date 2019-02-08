From: "erobl" <erobl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Fri, 08 Feb 2019 20:58:08 +0000
Message-ID: <22014.c461944502@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-461944502
X-GitHub-Login: erobl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I looked around the code that generates the *.dtb files, and looking at [this line](https://github.com/NixOS/nixpkgs/blob/c7afdaf5cd93bcf69f45e7136eb12d9eaf47d1e9/pkgs/os-specific/linux/kernel/linux-rpi.nix#L49), it copies the bcm2708-rpi-b-plus.dtb to bcm2835-rpi-a-plus.dtb, for the old model. This does work on my model (at least using it manually), so maybe someone could commit the extra line that adds `copyDTB bcm2710-rpi-3-b-plus.dtb bcm2837-rpi-3-a-plus.dtb` to that file? It's an easy fix, at least for now.
