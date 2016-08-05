From: "joehenry087" <joehenry087@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'systemctl list-unit-files' lists 99% of services as "bad" on aws nixos 16 fresh instance
Date: Fri, 05 Aug 2016 14:39:42 +0000
Message-ID: <17539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17539
X-GitHub-Login: joehenry087
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Just starting up any of the nixos v16 AMIs on a fresh EC2 machine, I can't get my service to run from the configuration file. So I ran 'systemctl list-unit-files' and nearly every service's state is "bad", and a few are "masked". 

I can't get any systems to start either.

I'm not sure if this is just an EC2 thing or what.
### Steps to reproduce

AWS EC2 -> Launch Instance -> Select a nixos v 16 instance from the Community Instances
Start it up.
SSH in and try to get any service running.
## Technical details
- System: 16.03.509.002d151 (Emu) - Occurs on any of the v 16 amis
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.509.002d151"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17539
