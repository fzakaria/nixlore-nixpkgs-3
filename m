From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Fri, 22 Apr 2016 02:04:55 +0000
Message-ID: <13602.c213209529@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-213209529
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this sound reasonable?

I don't think this is reasonable.
1. The goal of NixOS is to create a better packaging system (as claimed on the [NixOS about page](http://nixos.org/nixos/about.html)). Such a goal requires creative thinking and design, and a willingness to break from existing structures.
2. Chaos is necessary; it is the source of creativity. Creative work doesn’t happen by plan and control.
3. Some structure is needed too, but the existing structure of Git, Nix, Hydra, Mention-Bot, and Travis are sufficient, and can be extended if needed. Packaging software does not have much room in which to make mistakes (besides 'maintainer patches' such as the Debian OpenSSL debacle).
4. Even if some commits are bad ideas from some perspective, it is only by looking at such commits that a real solution can be created. Software is developed upon such anti-patterns.
5. Reverting commits or closing PRs unmerged does not progress the project; it only creates a situation of confusion and disorder. The commits were made for a reason, to fix a problem; removing them makes the problem worse, and adds a second problem of determining what will and will not be reverted, or of maintaining disparate forks.
6. With the large collections of software that Nixpkgs deals with, chaos is guaranteed. Preventing chaos is a losing battle.

NixOS should embrace the lack of order, and be open to adding new things as they come up. With this it will keep attracting new contributors, and not lose old ones. A MAINTAINERS file will become an intractable ordeal, with all of the changes and mass-rewrites of packages. Instead, this issue should be closed, and the reverts reverted so that NixOS can be recognized as an open project.
