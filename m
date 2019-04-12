From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Fri, 12 Apr 2019 08:32:17 +0000
Message-ID: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: It _may_ be easier to start by looking at https://discourse.nixos.org/t/wip-rfc-a-new-nixpkgs-frontend-for-language-infrastructures/3447
Edit: I made a WIP PoC library https://github.com/deliciouslytyped/nix-rootedoverlay/ , it still needs a lot of work but seems to be functional.
~~Edit: **Help wanted**: someone to hand-hold me through the fixpoint stuff needed for overrides in this infrastructure~~ I think I figured it out.

There are various separate, probably incompatible implementations of plugin infrastructure across nixpkgs, examples being at least:

(NOT REVIEWED indicates the author is tentatively aware of a plugin system but has not inspected the implementation)

- TODO, list here
- a not-yet-upstreamed implementation for Ghidra cannibalized from Idris
- NOT REVIEWED: Idris (see above)
- NOT REVIEWED: firefox / other mozilla software 
- NOT REVIEWED: Eclipse
- package managers of interpreted languages (TODO: any 'sub'-package manager?)
  - NOT REVIEWED: python packages
  - NOT REVIEWED: ruby
- NOT REVIEWED: Jekyll
- NOT REVIEWED: redmine
- NOT REVIEWED: perl https://github.com/NixOS/nixpkgs/pull/59215
- HYPOTHETICAL wine package management
- NOT REVIEWED retroarch
- NOT REVIEWED gnome-shell
- NOT REVIEWED terraform (was suggested for it's simplicity)
- NOT REVIEWED r/rstudio/rwrapper/rpackages
- NOT REVIEWED llvmPackages
No implementation:
- jenkins (?)

CONSIDER: asking maintainers of the various systems for input

The more advanced implementations usually (TODO: substantiate this) use some kind of fix-point mechanism which can be quite hard to understand.

Would it be possible and reasonable to factor out a plugin handling API that can be specialized to various desired implementations, such that the internal mechanisms do not need to be understood by the user? This could also result in the overall simplification of these components of nixpkgs.

A generic plugin system should:
- provide one or more (possibly extensible) methods of applying plugins to a package:
  - feeding plugins back into the original derivation, e.g.
    `{..., plugins ? ... }: mkDerivation ...`
  - merging base and plugin derivations via something like `symlinkJoin`.
    This has the advantage of being faster and less wasteful than rebuilding the base package, but may fail with improper symlink handling? This also may have other failure modes such as runner makeWrapper scripts referring to the original derivation, resulting in the plugins being ignored because they are in a new derivation. (TODO: elaborate on this, this is an issue I ran into.)
  - ...other...?
- provide the ability to have in-tree (nixpkgs) plugins
- provide the ability to have out-of-tree plugins via overrides, overlays, or some similar mechanism
- ...other...?

Pending questions:
- What makes a plugin system a plugin system? (I.e. what is the scope of this?)
- how does https://github.com/NixOS/nixpkgs/pull/44196 relate?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59344
