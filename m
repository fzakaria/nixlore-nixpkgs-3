From: "alxempirical" <alxempirical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox appliance doesn't start graphic environment
Date: Tue, 21 Jun 2016 07:46:33 +0000
Message-ID: <16321.c227365325@nixpkgs.nixlore.dev>
In-Reply-To: <16321@nixpkgs.nixlore.dev>
References: <16321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16321#issuecomment-227365325
X-GitHub-Login: alxempirical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also observed this.  Bizarrely. the third time I re-imported the `ova` into virtualbox, the KDE login manager appeared.

But `sudo nix-channel --update && sudo nixos-rebuild switch` kills the graphical enviroment!

The reason I was re-importing the `ova` was that after the above upgrade command, `sudo` stopped working.  I would get a message along the lines of `Who are you?  Unknown user demo.`  And I couldn't log back in.  This persisted across reboots.  But this failure stopped at the same time the KDE enviroment started working.
