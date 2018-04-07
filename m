From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can NixOS be easier to install into baremetal?
Date: Sat, 07 Apr 2018 01:20:11 +0000
Message-ID: <38499.c379422163@nixpkgs.nixlore.dev>
In-Reply-To: <38499@nixpkgs.nixlore.dev>
References: <38499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38499#issuecomment-379422163
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completely disagree with OP. Desktop user here, Nixos newbie, no Haskell experience, I have installed and used Gentoo, Arch(classic), many times installed Debian Stable. Nixos is a huge paradigm shift - some things are different, because the concepts are different and do not apply to it - not because there is no time to make a GUI installer.

With Debian people just add stuff over time - which is much quicker, much more convenient - but then stuff breaks and all hell goes loose. This applies to all classic binary distributions.  
This is completely different with NixOS - because it "uses programming language as a configuration file" and only because of this it flexible and future proof. The price for this is a steep learning curve for user, because of total paradigm shift. After user understands its principles and can create plausible configuration.nix, everything is set and in the almost impossible case of rootfs becoming trashed (because rootfs in nixos is read-only), the new reinstallation comes down to mounting the FS, copying existing configuration.nix over and launching "nixos-install" with no fiddling past that. The Debian would kill many hours again in contrast.   

TL;DR
NixOS is upfront configuration, where configuration is code and state is atomic; where in Debian configuration is direct edit (manual and automatic) of many text files with need for manual interventions during migration, during which system risks staying in half-broken state.

> It's too manual and no installer. Am I asking too much?  

Basically yes, please see yourself:  
The installer is called nixos-install and it does everything what upfront configuration installer should do.  
The "too manual" is inevitable, because its the very nature of Nix. Writing code is always manual, in nix - configuration is not just text, but code and there is a good reason for it to be so, as the payback is flexibility, future proof and saving of lots of headache at price of slower learning pace.
