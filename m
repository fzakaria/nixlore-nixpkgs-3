From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide: abandon Google Code homepages
Date: Sat, 28 Oct 2017 15:42:44 +0000
Message-ID: <30846.c340200034@nixpkgs.nixlore.dev>
In-Reply-To: <30846@nixpkgs.nixlore.dev>
References: <30846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30846#issuecomment-340200034
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedbacks.

@jtojnar yes it's always a bit tricky when the former Gcode repo does not provide an explicit link to a new home. Two changes I made are debatable : `garmintools` and `gtkdialog` since they are more or less a third-party effort to clone the repo on GitHub in case the initial one should disappear.
I'm totally ok to keep the archived Gcode page as homepage for these two packages. We just don't know how long it will stay around... My guess is we will be deprecating those packages before Google decides to take it down.

@FRidh yes some of them are clearly outdated but I found myself reluctant to mark them as broken because as long as the source are available and it compiles, someone might still be using it (inside or outside of the nixpkgs tree).
The main goal of this PR was mostly about refreshing meta.homepage attributes and it would be up to the maintainers & users of each package to say what's still needed and what's not.

Two obvious cases though:
- `slimrat` : declared in a coma on its homepage and rapidshare does not exist anymore
- `tmin` : officially deprecated in favor of `afl-tmin` from the american fuzzy lop package already available in nixpkgs

-> Should I mark these 2 as broken ?
