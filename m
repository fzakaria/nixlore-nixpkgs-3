From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Sat, 05 Mar 2016 13:28:17 +0000
Message-ID: <13566.c192642036@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566#issuecomment-192642036
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a legit build failure:

```
# github.com/gogits/gogs/models
go/src/github.com/gogits/gogs/models/repo.go:374: cannot use true (type bool) as type git.PullRemoteOptions in argument to git.Pull
builder for ‘/nix/store/7bbw82k9zd4fibzgz7g9z22dy40ilxl1-go1.5-gogs-20160227-d320915.drv’ failed with exit code 44
error: build of ‘/nix/store/7bbw82k9zd4fibzgz7g9z22dy40ilxl1-go1.5-gogs-20160227-d320915.drv’ failed
The invocation of "nix-build -A gogs /home/travis/.nox/nixpkgs" failed
```
