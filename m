From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] simgrid: 3.13 -> 3.17 clean and add options
Date: Thu, 23 Nov 2017 10:05:21 +0000
Message-ID: <31963.c346575725@nixpkgs.nixlore.dev>
In-Reply-To: <31963@nixpkgs.nixlore.dev>
References: <31963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31963#issuecomment-346575725
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming that `origin` is your fork remote, you can fix this with the following commands:

```console
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream master
git rebase --onto upstream/master HEAD~5 HEAD
git branch -D update-simgrid
git checkout -b update-simgrid
git push origin --force update-simgrid
```
