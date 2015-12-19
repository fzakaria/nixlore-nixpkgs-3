From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git annex assistant should probably have lsof as a dependency
Date: Sat, 19 Dec 2015 08:36:25 +0000
Message-ID: <11824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11824
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently running on nixos 15.09 and installed git-annex with assistant via:

> nix-env -iA nixos.haskellPackages.git-annex-with-assistant

When I started the assistant, it printed a disconcerting warning:

> % git annex assistant --autostart
> git-annex autostart in /home/ellis/repo/doc-ver
> git-annex: The lsof command is needed for watch mode to be safe, and is not in PATH.
> To override lsof checks to ensure that files are not open for writing
> when added to the annex, you can use --force
> Be warned: This can corrupt data in the annex, and make fsck complain.

Installing lsof resolved the problem.  Should lsof be made a dependency of git-annex?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11824
