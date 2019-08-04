From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sun, 04 Aug 2019 20:19:09 +0000
Message-ID: <65802.c518033125@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-518033125
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have close to no experience with cgroups, so just making sure I understand it correctly:

Your hypothesis is that the memory of the nix-daemon is for some reason limited to 16G and too many JVMs with big memories take up all that space? But you've been able to reproduce the issue even with just 4 threads?

Seems weird to me, especially since the limit is much lower for me:
```
$ cat /sys/fs/cgroup/memory/system.slice/nix-daemon.service/memory.memsw.max_usage_in_bytes
2 164 617 216
```

And I've never seen this with 4 threads.

The limit is for jmol interaction in general, not just tests. Still, if we have good reason for it I can propose a reduction upstream. Not sure if the 512M limit has any particular reason.
