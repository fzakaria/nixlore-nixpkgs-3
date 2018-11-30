From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A range of changes committed to staging-18.09/release-18.09 is lost
Date: Fri, 30 Nov 2018 18:27:03 +0000
Message-ID: <51281.c443294874@nixpkgs.nixlore.dev>
In-Reply-To: <51281@nixpkgs.nixlore.dev>
References: <51281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51281#issuecomment-443294874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: 
- - -
The best practice of reverting commit `Merge` from `Feature` branch to `Base` branch is:
```
git checkout Base
git revert Merge -m1 # assumes the usual convention about first and second parent
git push
git checkout Feature
git merge Base # pull the revert into this branch as well
git revert Base # and revert the revert
git push
```

It's not perfect, and you may still be "fooled" during some operations, e.g. `git branch --contains commit`, but it works reasonably well and you probably can't do much better with git.  I've done it several times in nixpkgs.
