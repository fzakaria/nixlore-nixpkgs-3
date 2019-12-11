From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Wed, 11 Dec 2019 02:04:29 +0000
Message-ID: <75079.c564343748@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-564343748
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nuance What does your system `/etc/nixos/configuration.nix` look like?

Normally PyTorch will find `libcuda.so.1` via `/run/opengl-driver/lib/libcuda.so.1`. The `/run/opengl-driver` symlink is created by `/etc/tmpfiles.d/nixos.conf` when `hardware.opengl.enable` is `true` (implied by `services.xserver.enable = true`), and should include the `libcuda.so.1` symlink if `"nvidia"` is in `services.xserver.videoDrivers`.
