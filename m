From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set maxJobs (and others?) to lower priority in generated hardware-configuration.nix
Date: Wed, 18 Feb 2015 10:59:36 +0000
Message-ID: <6429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6429
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the mailing list:

> > I can't set nix.maxJobs in configuration.nix, because it is set in
> > hardware-configuration.nix:
> > 
> > error: The unique option `nix.maxJobs' is defined multiple times, in
> > `/etc/nixos/hardware-configuration.nix' and
> > `/etc/nixos/configuration.nix'.
> > 
> > Of course, I could work around this by editing
> > hardware-configuration.nix, but then the change would be lost the next
> > time I run nixos-generate-config. Is there a better way to do this?
> 
> This should work:
> 
>  nix.maxJobs = mkForce 4;
> 
> **I guess the option definition in hardware-configuration.nix should be given a
> lower priority to prevent this problem.**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6429
