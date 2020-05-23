From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemctl kexec always boots /nix/var/nix/profiles/system even if custom profile is selected in nixos-rebuild
Date: Sat, 23 May 2020 19:11:17 +0000
Message-ID: <50300.c633120280@nixpkgs.nixlore.dev>
In-Reply-To: <50300@nixpkgs.nixlore.dev>
References: <50300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50300#issuecomment-633120280
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, there already is `nixos/modules/system/boot/kexec.nix`, which creates a `prepare-kexec.service with `WantedBy=kexec.target` that loads the kernel from `/nix/var/nix/profiles/system/kernel`.

I built a new kernel with a custom cmdline (by setting `boot.kernelParams = ["foo"]';`), and after a `nixos-rebuild boot`, `/nix/var/nix/profiles/system/kernel-params` contains "foo".

Are you sure this is still a problem?
