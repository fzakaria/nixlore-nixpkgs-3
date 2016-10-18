From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: libsystemd fix
Date: Tue, 18 Oct 2016 17:53:14 +0000
Message-ID: <19658.c254586684@nixpkgs.nixlore.dev>
In-Reply-To: <19658@nixpkgs.nixlore.dev>
References: <19658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19658#issuecomment-254586684
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this: Starting a container works on 16.09 as opposed to master, but applying cgroups doesn't work. We should backport this, maybe even the version bumps.

16.09 with rkt 1.12.0:

```
stage1: warning: libsystemd not found even though systemd is running. Cgroup limits set by the environment (e.g. a systemd service) won't be enforced.
stage1: continuing with per-app isolators disabled: unable to open a handle to the library
```

master with rkt 1.17.0:

```
stage1: warning: libsystemd not found even though systemd is running. Cgroup limits set by the environment (e.g. a systemd service) won't be enforced.
stage1: error getting container subcgroup: unable to open a handle to the library
```

I am building & testing your fix right now, but that should fix it.
