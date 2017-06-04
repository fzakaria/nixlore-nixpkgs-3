From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apvlv: copy main_menubar.glade to out dir
Date: Sun, 04 Jun 2017 09:54:26 +0000
Message-ID: <26368.c306030182@nixpkgs.nixlore.dev>
In-Reply-To: <26368@nixpkgs.nixlore.dev>
References: <26368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26368#issuecomment-306030182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While using `git rebase` is in theory possible, it is much easier to use `git cherry-pick`.
This is usually done by the maintainers of nixpkgs and not by the contributors.
The workflow looks like the following (for a maintainer):
``` bash
git fetch upstream release-17.03 # upstream git remote points to github.com/NixOS/nixpkgs on my system
git checkout upstream/release-17.03
git cherry-pick -x <commit hash>
git push upstream HEAD:release-17.03
```
