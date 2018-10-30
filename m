From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium build cycling on Hydra
Date: Tue, 30 Oct 2018 09:12:22 +0000
Message-ID: <49442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49442
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chromium builds are now repeatedly "aborted" on Hydra.nixos.org, and it isn't even clear why.  The result is huge waste of resources, and blocked channel due to never finishing.

Examples:
 - https://hydra.nixos.org/build/83226757#tabs-buildsteps
 - https://hydra.nixos.org/build/83250657#tabs-buildsteps
 - https://hydra.nixos.org/build/83250711#tabs-buildsteps

I see it happening on two different machines.  @edolstra: any idea how to get some logs from the abortions?  Otherwise I can't see how to deal with it.  Also /cc @grahamc (Packet machines).

My first guess would be that it exhausts some resource, e.g. `/tmp/` space.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49442
