From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duplicated XDG_DATA_DIRS in Qt applications
Date: Mon, 23 Sep 2019 16:01:45 +0000
Message-ID: <69277.c534166495@nixpkgs.nixlore.dev>
In-Reply-To: <69277@nixpkgs.nixlore.dev>
References: <69277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69277#issuecomment-534166495
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `konsole` wrapper only includes the `kwallet` paths once.

> Each store path should only be listed once.

This is a known issue with `makeWrapper`: Running a wrapped program inside another wrapped program compounds their environments. In this case, probably, `konsole` forks and re-execs itself.

I am open to suggestions about how to fix the underlying problem in `makeWrapper`.

(This is probably not related to #69272.)
