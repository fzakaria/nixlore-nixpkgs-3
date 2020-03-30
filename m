From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Mon, 30 Mar 2020 20:44:21 +0000
Message-ID: <42379.c606239566@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-606239566
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've run into this on occasion as well. Today I figured out that `mv -iv .git .gitout` makes the rebuild work; then `mv -iv .gitout .git` to put it back after. No real insight on _why_ it sometimes fails when it's a git repo though. :-/

wow I just hit this after adding a bunch of remotes and typing `git remote update`. It looks like it happens if there are too many refs in `nixpkgs/.git/packed-refs`? This is a very weird bug.
