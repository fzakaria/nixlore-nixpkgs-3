From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Fri, 19 Jun 2020 16:59:10 +0000
Message-ID: <88928.r434222664@nixpkgs.nixlore.dev>
In-Reply-To: <88928@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#pullrequestreview-434222664
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First of all, thank you for contributing to Nixpkgs!
I have a couple things to ask before merging this, sorry if this feels pedantic.
- You should separate the changes where you add yourself to the maintainers list from the "init" commit.
- Since it's not essential to keep the history of you changes in `master`, you should "squash" the later commits (0.20 -> 0.21, etc.) into the first one to make a single "init at 0.23.0" commit.

Usually this kind of things are done with an interactive rebase: `git rebase -i`, however If you are unfamiliar with git, the simplest thing to do here is:

- do a soft reset to the undo all your commits (`git rebase HEAD~6`),
- redo `git add ...` and `git commit`,
- and finally `git push --force origin` to update the remote branch

Regarding https://github.com/NixOS/nixpkgs/issues/88903#issuecomment-633736220: packages built from source are preferred for various reasons but it's ok to just fetch a binary. You are also quite fortunate because Navidrome is a go module, which is not difficult to package. Maybe for the next time you update the package you could try to built it from source. There are instructions in the manual [here](https://nixos.org/nixpkgs/manual/#ssec-go-modules).

If you have trouble with anything, just ask.

PS: nice to seen a fellow autistico, ciao!
