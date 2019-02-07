From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion on "pkgs" caused by hardware/video/amdgpu-pro.nix and hardware/video/ati.nix
Date: Thu, 07 Feb 2019 00:10:01 +0000
Message-ID: <55199.c461239670@nixpkgs.nixlore.dev>
In-Reply-To: <55199@nixpkgs.nixlore.dev>
References: <55199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55199#issuecomment-461239670
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same appears to happen just by setting `services.xserver.enabled = true`:
https://gist.github.com/adamtulinius/98cc6dd4018bdf82e7302135f9a2b5c3

the `xserver`-module also modifies `nixpkgs.config.xorg.abiCompat`, among others.
