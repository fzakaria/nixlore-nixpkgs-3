From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go 1.0.3: Fix broken build due to gcc 4.8 bugs
Date: Thu, 01 May 2014 07:22:02 +0000
Message-ID: <2418.c41887088@nixpkgs.nixlore.dev>
In-Reply-To: <2418@nixpkgs.nixlore.dev>
References: <2418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2418#issuecomment-41887088
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I usually do:

```
$ nix-build -A package.src
/nix/store/HASH-package.tar.gz
$ tar xvf /nix/store/HASH-package.tar.gz
$ cd package
$ git init
$ git add .
$ git commit -m "Initial import of package"
Hack the source
$ git commit -av   # write commit message in editor
$ git format-patch HEAD~1   # or HEAD~N if you wrote N commits
```

Now git has written one patch (per commit). Move/rename the patch next to the package expression file and set `patches = [ ./the-fix.patch ];` in the expression.

Another way is to extract the source archive twice and append the name `.orig` to the original. Hack the other source tree and run `diff -uNr package.orig package > the-fix.patch`. You can write a description afterwards, at the top of the patch file (before `diff [...]`.
