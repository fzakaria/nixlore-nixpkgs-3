From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] linux: really remove 5.5
Date: Thu, 23 Apr 2020 20:22:30 +0000
Message-ID: <85845.c618645830@nixpkgs.nixlore.dev>
In-Reply-To: <85845@nixpkgs.nixlore.dev>
References: <85845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85845#issuecomment-618645830
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roger that :D I really do need to automate these things...

Edit: That script runs out of memory after about 2 minutes every time I run it oO

```
upstream_nix on  master λ ../outpaths.nix
[1]    29451 killed     ../outpaths.nix
```

`journalctl -xe`:
```
Apr 23 16:28:29 nixus kernel: oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/user.slice/user-1000.slice/session-2.scope,task=nix-env,pid=29451,uid=1000
Apr 23 16:28:29 nixus kernel: Out of memory: Killed process 29451 (nix-env) total-vm:6640104kB, anon-rss:6563432kB, file-rss:4kB, shmem-rss:0kB, UID:1000 pgtables:12956kB oom_score_adj:0
Apr 23 16:28:30 nixus kernel: oom_reaper: reaped process 29451 (nix-env), now anon-rss:0kB, file-rss:0kB, shmem-rss:0kB
```
