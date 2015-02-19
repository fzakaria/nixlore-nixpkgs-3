From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler-head: fix sha256
Date: Thu, 19 Feb 2015 11:13:44 +0000
Message-ID: <6409.c75035540@nixpkgs.nixlore.dev>
In-Reply-To: <6409@nixpkgs.nixlore.dev>
References: <6409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6409#issuecomment-75035540
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I have have been testing the `make_deterministic_repo` function locally to try to understand how it works and how it relates to this problem. 

I was trying out different scenarios when you select a specific commit but do so in different ways so that the files in the .git are different after running the `make_deterministic_repo` function. Such as:

```
$ git clone https://github.com/bundler/bundler.git
$ pushd bundler
$ git checkout a2343c9eabf5403d8ffcbca4dea33d18a60fc157
$ git branch
* (no branch)
  master
$ popd

$ git clone https://github.com/bundler/bundler.git bundler2
$ pushd bundler2
$ git checkout a2343c9eabf5403d8ffcbca4dea33d18a60fc157 -b test
$ git branch
  master
* test
$ popd
```

They are on the same commit, but on a different branches which will make the files `.git/HEAD`, `.git/packed-refs` and `.git/info/refs` differ.

Maybe something like that happened in this case?
Could there be a way to in the `make_deterministic_repo` function make sure that the local branch is always set up the same way?
