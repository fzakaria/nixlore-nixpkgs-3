From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot with LVM + LUKS
Date: Sun, 07 Jan 2018 13:10:04 +0000
Message-ID: <33565.c355821839@nixpkgs.nixlore.dev>
In-Reply-To: <33565@nixpkgs.nixlore.dev>
References: <33565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33565#issuecomment-355821839
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yey, setting `preLVM = false` to that LUKS device fixed the issue!

https://github.com/NixOS/nixpkgs/blob/fb2e3e9d5ef5068b1c90e4d24f81fe1701f27ef9/nixos/modules/system/boot/luksroot.nix#L315

However,

- Could this be detected automatically when running the hardware configuration?
- I'm worried about the comment `# FIXME: get rid of this option.`. Indeed, I needed this option so I hope it won't be removed.
- I don't think the current boot system supports LVMs and LUKSes nested recursively, that is, LVM inside LUKS inside LVM inside LUKS inside LVM etc. Not sure why anyone would make such construction though, but some kind of nesting might be useful in some cases? Maybe not worth supporting but if it was possible to write the init script so that arbitrary nesting is supported, it'd be great.
