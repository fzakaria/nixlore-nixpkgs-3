From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Fri, 11 May 2018 22:23:29 +0000
Message-ID: <33219.c388500374@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-388500374
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I still don't understand why it would break non-interactive non-login uses. Presumably in those cases you want to use the given environment, not to override it? For example, consider a script that runs `$PAGER` when it executes. When I run the script from cron I might prefer to have `PAGER=cat` but I still want the standard `PAGER=less` when running the script manually. So I wouldn't want the shell to override my environment much like the `XDG_DATA_DIRS` case in the original message.

Then again, I still want to create login shells with restored variables when I so desire, like so:
```console
$ export FRESH_VAR=foo PAGER=more ; bash -c 'echo $FRESH_VAR - $PAGER'
foo - more
$ export FRESH_VAR=foo PAGER=more ; bash --login -c 'echo $FRESH_VAR - $PAGER'
foo - less -R
```

While having set-environment skip existing variables would work with the first case (honoring existing environment for non-login shells) I don't see how it could be made to work with the second (overriding existing environment for login-like shells).
