From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Fri, 05 Jun 2015 09:57:44 +0000
Message-ID: <8160.c109241922@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-109241922
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I agree. Basically nixos-rebuild should first only update nix.conf
(easiest is to overwrite the file during the run) and test that nix still
works with that config before running the system build. Then it can revert
the file before updating the system.

Even better of course would be providing the new config via an environment
variable but I don't think that works via nix-daemon.

On Thu, Jun 4, 2015, 12:16 AM Carter Charbonneau notifications@github.com
wrote:

> Currently, nixos-rebuild puts them into /etc/nix/nix.conf for nix's next
> invocation. For most of the options, this is fine (if sub-optimal), but for
> the chroot options (buildUseChroot and chrootDirs) these options make
> another build of nixpkgs necessary (using --option for nixos-rebuild
> _should_ work, but they didn't). This recently bit me in #2387
> https://github.com/NixOS/nixpkgs/issues/2387.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8160.
