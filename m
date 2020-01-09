From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Thu, 09 Jan 2020 00:16:58 +0000
Message-ID: <73764.c572320616@nixpkgs.nixlore.dev>
In-Reply-To: <73764@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#issuecomment-572320616
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't forget to squash the commits, to squash the last 6 commits into the first you can do:
```
git reset HEAD~5 # put the last 5 changes into unstaged
git add pkgs/
git commit --amend --no-edit # amend into previous commit
git push <fork> <branch> --force
```
for other incremental changes into the last commit, you can just do:
```
git add pkgs/
git commit --amend --no-edit # amend into previous commit
git push <fork> <branch> --force
```
