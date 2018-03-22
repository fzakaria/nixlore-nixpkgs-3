From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: make systemd-nspawn work out of the box on a NixOS root filesystem
Date: Thu, 22 Mar 2018 00:23:26 +0000
Message-ID: <35364.c375138600@nixpkgs.nixlore.dev>
In-Reply-To: <35364@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364#issuecomment-375138600
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found out the reason for why nix-build did just return nothing was actually in my code! I fixed that now! :tada: for which I had to put `/etc/os-release` in the docker image as well, though. But as already said, should be fine, docker just ignores it and it's more like something informational to the admin regarding what this thing in here, far from a standard linux root fs hierarchy before the first boot, actually is.

The minimal commands to test this:
1. create `/etc/systemd/nspawn/nixos-test.nspawn` with
  ```
  [Exec]
  Boot=no
  Parameters=/init
  ```
2. Execute:
  ```
  $ nix-build path/to/nixpkgs/nixos/release.nix -A containerTarball.x86_64-linux
  $ sudo mkdir -p /var/lib/machines/nixos-test
  $ tar -C /var/lib/machines/nixos-test -xf /displayed/nix/store/path/…-tarball/tarball/nixos-system-x86_64-linux.tar.gz
  $ sudo machinectl start nixos-test
  $ sudo machinectl shell nixos-test
  $ sudo machinectl stop nixos-test
  ```

Finally, just works, with no container tarball modifications necessary! As soon as hydra builds this thing, a machinectl pull-tar will suffice, without any image modifications! :sweat_smile:
