From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Sun, 23 Jul 2017 17:57:29 +0000
Message-ID: <27427.c317270353@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317270353
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm trying to say is this:

Current treatment of newlines in both buildEnv and buildenv can be
treated as a bug that needs to be fixed. True. (I imagine there're more
such parsing bugs for files stored in `nix-support`. What would happen
if I concatenate some junk to a random file there? Nothing too good, I
suspect.) Silently doing the wrong thing is bad.

But before 3cb745d5a69018829ac15f7d5a508135f6bda123 that bug was never
triggered.

Since 3cb745d5a69018829ac15f7d5a508135f6bda123 is not a killer-feature
by any measure, it triggers that bug for many sinless packages, and that
bug is rather hard to debug, 3cb745d5a69018829ac15f7d5a508135f6bda123
needs to be reverted ASAP.

It can be cherry-picked back when the bug is dealt with, but not before.
