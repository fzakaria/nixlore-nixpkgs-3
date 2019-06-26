From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl8723de
Date: Wed, 26 Jun 2019 03:41:46 +0000
Message-ID: <63741.c505705329@nixpkgs.nixlore.dev>
In-Reply-To: <63741@nixpkgs.nixlore.dev>
References: <63741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63741#issuecomment-505705329
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link above shows how it is done for the ixgbevf driver. 

I suggest you do the following:

1. Check out a local version of nixpkgs
2. Create a new branch of channels/nixos-unstable
3. Add a new derivation for your driver similar to how it's done for ixgbevf
4. I'm assuming the kernel module is automatically loaded if the required hardware is present. If not, you can do the following in your config: ```boot.kernelModules = [ "rtl8723de" ];```
5. ```nixos-rebuild -I nixpkgs=path_of_your_nixpkgs_fork test```
