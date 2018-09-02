From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot load kvm_intel inside a VM (nested virtualisation)
Date: Sun, 02 Sep 2018 16:49:38 +0000
Message-ID: <27930.c417943781@nixpkgs.nixlore.dev>
In-Reply-To: <27930@nixpkgs.nixlore.dev>
References: <27930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27930#issuecomment-417943781
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do others still have this issue today?

On a host with current nixos-unstable and kernel 4.14, I can run nested kvm guests inside a libvirt qemu guest (NixOS or Arch) without problems.
All I had to do is  `boot.kernelModules = [ "kvm-intel" ];` and
`boot.extraModprobeConfig = "options kvm_intel nested=1";`.
