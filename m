From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Thu, 16 Apr 2015 14:43:16 +0000
Message-ID: <7406.c93751982@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-93751982
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was inexact, edited above: the grub menu items are (and probably should be) machine-independent, but composing the list is done during `nixos-rebuild switch`, which seems the easiest place to extend with detection and adding other systems. Perhaps configuration.nix could allow some further customization of this phase (we have `boot.loader.grub.configurationLimit` already), but detecting other systems and adding them somewhere _by default_ seems fine to me.
