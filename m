From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / install-grub.pl broken in current master (may break upgrading between major NixOS releases)
Date: Wed, 24 Sep 2014 09:59:18 +0000
Message-ID: <4236.c56649018@nixpkgs.nixlore.dev>
In-Reply-To: <4236@nixpkgs.nixlore.dev>
References: <4236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4236#issuecomment-56649018
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I don't understand enough Perl to grasp what difference the fix from 13ca3708b55db0f264f4352ebc30ef457a036f00 makes, but my intuition is that `install-grub.pl` failed because it didn't like the contents of `/nix/var/nix/profiles/system` (which was set up previously by a broken version of that script). I suspect that resetting that link to a stable version is what made the difference; we probably could have left out the step of running `nix-collect-garbage -d` and the error would have been gone just as well.

To figure that out, someone would have to break his system and experimentally confirm whether steps (1) and (2) suffice to fix it. Don't look at me, though, I'm not going to do that. ;-)
