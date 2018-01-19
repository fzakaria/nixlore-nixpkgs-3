From: "SLNOBody" <SLNOBody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-less profile/module in nixpkgs/nixos?
Date: Fri, 19 Jan 2018 02:24:17 +0000
Message-ID: <33940.c358847405@nixpkgs.nixlore.dev>
In-Reply-To: <33940@nixpkgs.nixlore.dev>
References: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940#issuecomment-358847405
X-GitHub-Login: SLNOBody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is an idea how this could be done properly, I'd be happy to take a shot at it.

Simple: completely separate bootloader profile generation from init profile generation as GuixSD and SLNOS do.

TBH, I find the current way NixOS does bootloaders (and, as consequence: the lack of proper PXE booting I implemented over changes rejected in NixOS somewhere around #2920, proper live ISOs discussed on "nix-devel" on 2014-02-19, and this issue) strange, to say the least.

"Did you know, that every NixOS profile carries a script that is ought to be able to parse all future versions of all other NixOS profiles to generate GRUB menus for them?"
"Eh? I'm pretty sure that is impossible."
"Moreover, did you know that those scripts run on configuration switches, not on profile updates. I.e. that your GRUB menu is almost always stale?"
"Why haven't anybody fixed that already?"
"Because @edolstra said it was okay the way it is." (See conversation between me and @edolstra on "nix-devel" dated 2014-02-19..2014-02-25.)

Such is life.
