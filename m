From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] i686 support
Date: Wed, 01 Nov 2017 13:59:03 +0000
Message-ID: <31089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31089
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose to add a very-low priority jobset following nixos-17.09 that builds for `i686-linux`, as I hear the platform is still useful to *some* people.

Current status on 17.09 and onwards: The big channels still contain i686 minimal ISOs, and a few packages and most NixOS tests get built on i686, but they are not considered channel blockers.

#### Proposed state:
- Additionally have binaries for "everything" on 17.09, but without any guarantees/obligations about them.
- Done via a separate jobset, evaluating (say) once a week, with minimal build shares, no e-mails sent to maintainers.  As it is now, x86 is the least stressed platform pair on Hydra, so this should have minimal impact.
- Possible downside: I'm not sure about the significance of impact on the bills from Amazon :-)  /cc @edolstra.

I can easily set it up myself, once there's rough consensus.
For (links to) related discussions see: https://github.com/NixOS/nixpkgs/pull/27923

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31089
