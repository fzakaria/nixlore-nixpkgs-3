From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: fix build on darwin
Date: Thu, 31 Dec 2026 09:37:39 +0000
Message-ID: <609521.r6572638809@nixpkgs.nixlore.dev>
In-Reply-To: <609521@nixpkgs.nixlore.dev>
References: <609521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609521#pullrequestreview-6572638809
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built on `aarch64-darwin`. I tested on master and then this PR.
master fails and this PR correctly fixes it.

```
# master (7049159d32b1), clang 23.1.7
$ nix-build -A samba4
../../source3/lib/sysquotas_4B.c:138:32: error: incompatible pointer types passing 'struct dqblk *' to parameter of type 'caddr_t' (aka 'char *') [-Wincompatible-pointer-types]
-> task in 'sysquotas' failed with exit status 1

# this PR
$ nix run nixpkgs#nixpkgs-review -- pr 609521 -p samba4
1 package built:
samba4

$ ./results/samba4-aarch64-darwin/bin/smbclient --version
Version 4.25.4
$ ./results/samba4-aarch64-darwin/bin/smbd --version
Version 4.25.4
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
