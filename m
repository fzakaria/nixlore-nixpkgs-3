From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix determinism with leaveDotGit
Date: Sun, 02 Nov 2014 22:03:41 +0000
Message-ID: <4767.c61425943@nixpkgs.nixlore.dev>
In-Reply-To: <4767@nixpkgs.nixlore.dev>
References: <4767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4767#issuecomment-61425943
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar: Using libfaketime fixes the timestamps in the index. But there are more "bad things" (for determinsim) stored in the index:

```
$ git ls-files --debug
README.txt
  ctime: -3600:0
  mtime: -3600:0
  dev: 2049 ino: 765485
  uid: 1000 gid: 100
  size: 6   flags: 0
```

dev, ino (inode number), uid and gid are not deterministic.

For reference, here is the index format description: https://github.com/git/git/blob/master/Documentation/technical/index-format.txt.
