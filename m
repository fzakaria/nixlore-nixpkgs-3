From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.47 -> 0.47.1
Date: Tue, 21 Aug 2018 09:57:11 +0000
Message-ID: <45419.c414620016@nixpkgs.nixlore.dev>
In-Reply-To: <45419@nixpkgs.nixlore.dev>
References: <45419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45419#issuecomment-414620016
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failure looks like it is caused by a system limitation on the builder machine:
```
runtime: failed to create new OS thread (have 9 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
fatal error: newosproc
```
Should be ok on hydra.
