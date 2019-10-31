From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Thu, 31 Oct 2019 21:36:39 +0000
Message-ID: <70995.c548579019@nixpkgs.nixlore.dev>
In-Reply-To: <70995@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#issuecomment-548579019
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to help you out in the future, you can use `git add --patch` to iterate over what changes you want to stage, discard, edit, etc. 

Generally when doing multiple packages, I iterate over the whole change set in un-staged. Then when im making the commits, I'll just `git add path/to/fil` and use `git add -p python-modules/all-packages` to select the smaller changes that I want.

For editing a particular commit in a series, you should use `git rebase -i`, which will allow for you go to to a commit, make changes, then re apply the other commits on top of it
