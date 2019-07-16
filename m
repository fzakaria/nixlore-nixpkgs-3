From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: backport fix for pyc race condition, part 2
Date: Tue, 16 Jul 2019 20:31:25 +0000
Message-ID: <64900.c511974051@nixpkgs.nixlore.dev>
In-Reply-To: <64900@nixpkgs.nixlore.dev>
References: <64900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64900#issuecomment-511974051
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading more into the original patch: unless I'm mistaken there is actually a race condition in it too! Namely, in C (but not in Python) file is opened [exclusively](https://hg.python.org/cpython/rev/c16063765d3a#l3.37) to prevent concurrent writes but then `fclose()`d _before_ `rename()`, so another Python process can open `.tmp` file in this short period of time and begin writing while the file has already been renamed. This code isn't in final Python 3.4 release AFAICS so I suppose it has been replaced with something else.

Did I overlook something there? The fix is quite easy (move `fclose()` a bit further down) so I propose to do just that.
