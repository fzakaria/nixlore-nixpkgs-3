From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Sun, 11 Nov 2018 05:16:36 +0000
Message-ID: <50218.c437644619@nixpkgs.nixlore.dev>
In-Reply-To: <50218@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#issuecomment-437644619
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried testing this with Docker, but it looks like the `CONFIG_CGROUP_PERF` kernel option isn't enabled in the default Nixpkgs kernel, leading to some form of incompatibility between `gvisor` and Docker.  I initially get the following error:
```
error creating container: error configuring cgroup: mkdir /sys/fs/cgroup/perf_event: read-only file system
```

I can remount the `cgroup` filesystem as rw (`sudo mount -o remount,rw /sys/fs/cgroup`), but when doing that or patching `gvisor` to remove that cgroup from the controller set, I get the error:
```
unable to find "perf_event" in controller set: unknown.
```

I don't have time to rebuild my kernel with that cgroup option right now, but I'll try to get it to it soon, unless someone else wants to have a try!
