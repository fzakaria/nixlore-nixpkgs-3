From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add MAINTAINERS file + associated policy / tools
Date: Tue, 01 Mar 2016 20:24:24 +0000
Message-ID: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on http://lists.science.uu.nl/pipermail/nix-dev/2016-February/019811.html.

To prevent the Nixpkgs from descending into chaos, we need some policy about who is allowed to commit/merge what. We already have meta.maintainers for packages, but not for other parts of Nixpkgs/NixOS. In particular it's completely unclear who "owns" central parts like `lib/` so it risks becoming a free-for-all. 

So I would like to propose the following:
- Add a MAINTAINERS file (in the style of https://www.kernel.org/doc/linux/MAINTAINERS) listing who is responsible for particular topics / subsystems. This would generally only list things that cannot be expressed via the meta.maintainers field in packages or modules, such as cross-cutting concerns or general responsibility for a set of related packages like KDE. Example entry would be
  
  ```
  HASKELL INFRASTRUCTURE
  H: peti
  F: pkgs/top-level/haskell-packages.nix
  F: pkgs/development/compilers/ghc/*
  F: pkgs/development/haskell-modules/lib.nix
  ```
  
  where "H:" is a GitHub user name and "F:" are filename-matching regexps to help identify whether a particular change affects this subsystem (not required).
- Add meta.maintainers fields to NixOS modules.
- Document the policy (e.g. changes need approval from the responsible maintainers).
- Make a little tool that given a diff tells you who the responsible maintainers are. It would do this by 1) matching the modified files in the diff against the "F:" regexps in the MAINTAINERS file; and 2) looking for a meta.maintainers field in the modified files. Also make a GitHub bot that applies this tool to incoming PRs and pings/assigns the maintainers.

Does this sound reasonable?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13602
