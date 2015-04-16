From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Thu, 16 Apr 2015 14:36:20 +0000
Message-ID: <7406.c93750177@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-93750177
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the grub configuration is actually generated not only by nix expressions, because it has to iterate through all the system generations, doesn't it? See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl

The nix expression is used to generate the new grub entry, but then nixos-rebuild which installs grub will generate the full config.

So this is possible to achieve.
