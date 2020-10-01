From: "jigpu" <jigpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libwacom udev rules missing
Date: Thu, 01 Oct 2020 19:32:55 +0000
Message-ID: <52490.c702352276@nixpkgs.nixlore.dev>
In-Reply-To: <52490@nixpkgs.nixlore.dev>
References: <52490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52490#issuecomment-702352276
X-GitHub-Login: jigpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *believe* this issue is resolved. I still have no idea how to use NixOS, but I see that a 65-libwacom.rules file can be found on the filesystem when the libwacom package is installed. Furthermore, adding `services.udev.packages = [ pkgs.libwacom ];` to my `/etc/nixos/configuration.nix` file and rebuilding / rebooting seems to be sufficient to to have udev actually read and process these rules (verified by checking that the `ID_INPUT_TABLET_PAD=1` is found in the output of `udevadm info -n <path to path device>`
