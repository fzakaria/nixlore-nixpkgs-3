From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git package unnecessarily depends on GCC
Date: Sat, 06 Jul 2019 17:08:12 +0000
Message-ID: <64350.c508940742@nixpkgs.nixlore.dev>
In-Reply-To: <64350@nixpkgs.nixlore.dev>
References: <64350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64350#issuecomment-508940742
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A-ha. I understand what's happening on master. I'm not sure why I see something different on eeb9e6c.

That perl script is overwriting symlink to git with a copy of git. And it also incorrectly patches it so `strip` refuses to work on it:
```
strip:out/libexec/git-core/git-stash: file format not recognized
```
(this error is ignored and silenced to /dev/null, so you won't see it in build log)

Anyway, I'll make a pull request.
