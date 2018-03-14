From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Wed, 14 Mar 2018 12:00:36 +0000
Message-ID: <32588.c372996913@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-372996913
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup: i added these two options https://nixos.org/nixos/options.html#devicecommands - and later realized that i needed to replace `boot.initrd.availableKernelModules` with `boot.initrd.kernelModules`, so ahci and whatnot gets loaded asap. i'll look into that machine later today and report back, if this is still needed for me. (also, i remember kernel 4.9 working without these changes, but anything since 4.12 onwards was broken)
