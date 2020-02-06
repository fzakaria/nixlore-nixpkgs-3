From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlocate incorrectly warns about lack of user support
Date: Thu, 06 Feb 2020 14:43:34 +0000
Message-ID: <30864.c582937456@nixpkgs.nixlore.dev>
In-Reply-To: <30864@nixpkgs.nixlore.dev>
References: <30864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30864#issuecomment-582937456
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The warning is correct, but the wording is misleading. What it’s trying to warn you is not that `locate` will only run as `root`, but rather that `updatedb` will run as `root`.

This is warning is still confusing to me. If I'm building an index of files, I'd expect that if I run it as a non privileged user many files will not be reachable and therefore these won't end up in the locate database/index. Given the way `locate` works, I'd also expect to have one database per system, not one per user.
So from this my expectation is that `updatedb` can only successfully index *everything* if run as `root`.

In other words, I'm still not sure what is the purpose or goal of the message.
* Is it just that the `updatedb` command *needs* to run as `root`?
  * is this bad in any way?
  * why is this special given the purpose of the tool?
* Is it that the fact that it runs as `root` is in some way a security concern?
* Is this to clarify that despite the existence of an `mlocate` group (and user?) these are not actually used for indexing,

or is the point something else entirely.

Do other `locate` tools work in such a different way that justifies the existence of this warning for `mlocate`?
