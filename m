From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Sat, 30 May 2020 15:45:00 +0000
Message-ID: <88012.r421422153@nixpkgs.nixlore.dev>
In-Reply-To: <88012@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#pullrequestreview-421422153
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for fixing that `;` :) 

Yes, I think changing the config instead of writing a new one makes sense. I also found what I didn't like: There is `substituteInPlace`, which is the nix way of doing this, please use it :)

Also, it seems that your `git` maneuver didn't quite work out. I'd do it like this:
1.  `git rebase -i HEAD~8`, arrange it so it says 
```
edit e4c24c5f01c Adding myself to maintainer-list.nix
edit abea6c0cb84 Updating nixpkgs
fixup 060e7610aef Change rev to the tag instzad of commit
fixup 5e36b4a6f83 Update sha256
fixup c42534d86b5 Changed homepage in meta, since this isn't palemoon
fixup 38e8c1d7809 Updated maintainer-list.nix
fixup 70665668448 Removed gtk3 option
fixup a3a44bebd40 Changed 'icon' in the desktopItem
```
2. Use `git commit --amend` to change the commit message to `maintainers: add TheBrainScrambler`, then `git rebase --continue` to move to the next. 
3. Change the commit message of the second commit to `webbrowser: init at 29.0.0rc1`, `git rebase --continue`.
4. The other commits will be squashed into the second one without changing the message.

While writing I noticed something: We don't usually have non-stable releases in nixpkgs. This package should probably use version 28, and later update to 29. Do you mind changing the PR to use that?
