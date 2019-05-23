From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Thu, 23 May 2019 15:23:09 +0000
Message-ID: <18457.c495265378@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-495265378
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@husnoo The reasons are mostly technical, given even upstream considers their driver to be unstable and are thinking loudly about disabling it entirely.

This *could* be made "easy" by passing in the VBoxOGL driver (together with the required `libGL.so` symlinks) through `hardware.opengl.extraPackages`, behind a `virtualisation.virtualbox.guest.enableHardwareAcceleration` option. I'd be reluctant to unconditionally enable it on `virtualisation.virtualbox.guest.enable` together with the other additions, given its unstable nature (we could flip the default if/when things improve).

I was just assuming there wasn't too much need in supporting that, given nobody stepped up with a PR after [a possible solution was sketched in March 2017](https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-287473821).

I'd be happy to review a PR adding this option, though ;-)
