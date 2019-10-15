From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /boot/config.txt related questions for Raspberry Pi
Date: Tue, 15 Oct 2019 20:00:00 +0000
Message-ID: <67792.c542379810@nixpkgs.nixlore.dev>
In-Reply-To: <67792@nixpkgs.nixlore.dev>
References: <67792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67792#issuecomment-542379810
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems wonderfully interesting! Looks very promising.. 

It kind of surprised though that the changes of your PR seem pretty simple - you've only made the options a bit more concise and improved the expression of `pkgs.deviceTree.raspberryPiOverlays` right? Besides the parameters, is hardware still not working? Or are you waiting for upstream's changes which fixed https://github.com/raspberrypi/linux/issues/3198 to be released?

I'm excited someone with deeper understanding then mine has joined the discussion..

I understand the answer to my 2nd question is `pkgs.linuxPackages_rpi`. But what about the famous `/boot/config.txt`? With your changes, am I supposed to expect `nixos-rebuild` rewriting `/boot/config.txt` with the paths to my requested device tree files in somewhere in `/nix/store/`?
