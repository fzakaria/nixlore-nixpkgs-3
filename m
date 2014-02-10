From: "joeyh" <joeyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 22:37:57 +0000
Message-ID: <1725.c34693716@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34693716
X-GitHub-Login: joeyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peter Simons wrote:

> @joeyh, is there an easy way to bake the complete path of the git binary
> available at compile-time into the git-annex binary?

git-annex mostly runs git commands via a handful of utility functions, but
I have not had a reason before to ensure that every single git command
goes through those functions in cases where git is being run in some
special way. I think this finds most or all call sites:

joey@darkstar:~/src/git-annex>git grep '"git"'|grep -v doc/ | wc -l
63
joey@darkstar:~/src/git-annex>git grep '"git"'|grep -v doc/ | grep -v Test.hs |wc -l
34

It's not a huge job but not a small one either.

## 

see shy jo
