From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvish: add shellPath passthru
Date: Thu, 15 Feb 2018 03:50:37 +0000
Message-ID: <34991.c365818433@nixpkgs.nixlore.dev>
In-Reply-To: <34991@nixpkgs.nixlore.dev>
References: <34991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34991#issuecomment-365818433
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh I see why this is currently the case. Login will source /etc/profile which is not valid elvish and there's also  /nix/store/*-set-environment. hmm maybe wrap login-elvish in something like:
```sh
/bin/sh
source /etc/profile
exec elvish
```
or better yet, I'll see what is done for `fish`
