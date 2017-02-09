From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Thu, 09 Feb 2017 12:55:29 +0000
Message-ID: <14680.c278632749@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278632749
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a little surprising that it wants to rebuild this stuff. Feels like this may be a symptom of Nix not being initialized properly or something. I think there are too many unknowns for me to give more specific advice here, but consider that the install procedure (to disk, with bootloader) basically is
1. Build NixOS system on install host (strictly optional, you could use a pre-built system)
2. Prepare and mount filesystems; copy NixOS system from step 1 ontop
3. Install bootloader entry, arranging for it to run the NixOS kernel and stage2 init (which in turn runs activation)
4. Reboot

I'm sure that all the problems you're seeing stem from mismatches between the assumed and actual execution environment.
