From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Tue, 27 Apr 2021 21:15:00 +0000
Message-ID: <58121.c827935801@nixpkgs.nixlore.dev>
In-Reply-To: <58121@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#issuecomment-827935801
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably one of the hardest PR I've been involved into reviewing.

On the one hand, this is an amazing feature, and seems to work just fine... And the contribution has great value.

But on the other... Testing that the bootloader generation is not broken is **primordial**. This is because it would lock people out of their system if it fails.

Though, as we discussed earlier, a simpler test where we use the fallback location, like GRUB2 currently does, would be good to go forward. We care more about the fact that the bootloader still understand what configuration we generate than the actual initial installation and configuration steps.
