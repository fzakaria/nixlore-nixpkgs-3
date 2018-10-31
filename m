From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: remove obsolete dependencies
Date: Wed, 31 Oct 2018 17:20:35 +0000
Message-ID: <49536.c434774259@nixpkgs.nixlore.dev>
In-Reply-To: <49536@nixpkgs.nixlore.dev>
References: <49536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49536#issuecomment-434774259
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the failure on `aarch64-linux`, seems the compilation failed because it couldn't spawn more threads.

```
go tool compile: exit status 2
runtime: failed to create new OS thread (have 2 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
fatal error: newosproc
```
