From: "joeyh" <joeyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 17:47:04 +0000
Message-ID: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725
X-GitHub-Login: joeyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that git-annex can be installed without installing git. I assume this means any version of git could be installed with it.

However, at build time, git-annex checks the git version, and it builds this version into the binary as an optimization. Occasionally it will use new features provided by the version of git it was built against. (You can find these by grepping the source for Git.BuildVersion.older.)

I don't know if I understand how run-time dependencies between nix packages work, but from my Debian POV, git-annex needs to depend on git >= $build_version.

(There's also no way to use git-annex to do anything useful until git is installed, so I feel it's a bug that it doesn't pull in git -- although again I don't know that I understand nix's approach to dependencies.)

Thanks for packaging my software in nixos!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1725
