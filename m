From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: implement a trivial test for sudo
Date: Fri, 25 Mar 2016 09:54:11 +0000
Message-ID: <14190.c201224166@nixpkgs.nixlore.dev>
In-Reply-To: <14190@nixpkgs.nixlore.dev>
References: <14190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14190#issuecomment-201224166
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it passes here.

```
machine# [  135.451402] sudo[769]:    sybil : TTY=unknown ; PWD=/home/sybil ; USER=root ; COMMAND=/run/current-system/sw/bin/true
machine# [  135.520832] sudo[769]: pam_unix(sudo:session): session opened for user root by (uid=0)
machine# [  135.690844] sudo[769]: pam_unix(sudo:session): session closed for user root
machine# [  135.778424] su[756]: pam_unix(su:session): session closed for user sybil
machine: exit status 0
```

Looks to me like everything is in working order.
