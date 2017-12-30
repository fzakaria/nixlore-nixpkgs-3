From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sat, 30 Dec 2017 09:50:32 +0000
Message-ID: <33057.c354537128@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-354537128
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this cripples filtering in `nix-env -qa`, because `nix-env` touches neither of the two attributes by default.  I've fought that in #22277.  TL; DR: my conclusion there was to put the checks on the point when the `name` attribute is evaluated, as that's one of the few that `nix-env` does touch.  EDIT: the effect on the new `nix search` command seems the same, by a quick test.

*This issue of evaluation checks got really more complicated than I anticipated and I didn't manage to fix all problems before getting distracted by more urgent problems, though I _do_ plan to get back to it. BTW, changing `nix-env` would be cleaner, but such a change would be probably much more difficult to push through, especially to 1.11.*
