From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stage 1 boot script does not recognize existing init
Date: Wed, 31 Oct 2018 14:19:57 +0000
Message-ID: <49519.c434704960@nixpkgs.nixlore.dev>
In-Reply-To: <49519@nixpkgs.nixlore.dev>
References: <49519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49519#issuecomment-434704960
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>According to that everything is fine if the file exists or is NOT a symlink.

Not quite, since the whole test command is negated… Let me dig out my rudimentary knowledge of boolean logic:
`! test -e "$targetRoot/$stage2Init" -o ! -L "$targetRoot/$stage2Init"`
=> fail if not (it exists or not (it's a link))
=> fail if (it doesn't exist) and (it's not not a link) (De Morgan)
=> **fail if (it doesn't exist) and (it's a link)**
=> succeed if not ((it doesn't exist) and (it's a link))
=> succeed if (not it doesn't exist) or (it's not a link)
=> **succeed if (it exists) or (it's not a link)**

This means it will fail if it's an absolute symlink that doesn't resolve to an existing path in the initramfs root, since (it doesn't exist) and (it's a link) both apply — although such a link may very well resolve correctly in the system root.

It will also incorrectly perform the chroot if there is no filesystem entry at all ("it's not a link" is satisfied), resulting in a kernel panic rather than a debug shell.

This should be, as far as I understand it, "fail if it doesn't exist and it's not a link", or in other words "succeed if it exists or it's a link". I'll open a PR to fix it.
