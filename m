From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Tue, 03 Jul 2018 18:17:38 +0000
Message-ID: <42574.c402248417@nixpkgs.nixlore.dev>
In-Reply-To: <42574@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#issuecomment-402248417
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oyren No problem, I'll try to help!

Your main problem is you merged master into your development branch.

Here's a rough script for how to fix it:
```
# Start back before you merged master
git checkout -b fixup-write 8fa0c34
# now make your change for dontBuild again and commit it...

#rebase onto origin/master
git rebase -i origin/master
# use "reword" for " Write from Styluslabs (new package)"
# use "squash" for every other commit
# exit rebasing
# use "write_stylus: init at 209" for the reworded commit message
# push with -force to oyren:master (since that is where you based this PR on)
```
Please let me know if you get stuck!
