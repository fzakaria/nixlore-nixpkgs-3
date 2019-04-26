From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units associated with packages don't get picked up
Date: Fri, 26 Apr 2019 11:19:51 +0000
Message-ID: <42434.c487022597@nixpkgs.nixlore.dev>
In-Reply-To: <42434@nixpkgs.nixlore.dev>
References: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434#issuecomment-487022597
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this on NixOS? we use a patched systemd that looks for  unit files in non-standard locations.
And it even already looks for units in the profile, just only in the **default profile**
https://github.com/systemd/systemd/commit/9cfa7fb2cf17818f64e73c39f9389ca2d1462440

So, if you install as `sudo nix-env -iA evince` instead of `nix-env -iA evince` then systemd _should_ pick it up. Given
we already have a precedent of looking for unit files in the **default** profile, I don't see
why we wouldn't allow looking them up in different profiles as well.

Though, I'm pretty sure this part of our systemd fork is heavily undocumented and seems to be
mostly superseded by new nixos code that builds the `/etc/systemd/system` folder instead
