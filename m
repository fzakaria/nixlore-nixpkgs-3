From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.1
Date: Thu, 18 Oct 2018 11:53:38 +0000
Message-ID: <48631.c430979694@nixpkgs.nixlore.dev>
In-Reply-To: <48631@nixpkgs.nixlore.dev>
References: <48631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48631#issuecomment-430979694
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

errno 11 is EAGAIN, according to `clone(2)` it returns this when "Too many processes are already running; see fork(2)." `fork(2)`:

EAGAIN A system-imposed limit on the number of threads was encountered.  There are a number of limits that may trigger this error:

*  the RLIMIT_NPROC soft resource limit (set via setrlimit(2)), which limits the number of processes and threads for a real user ID, was reached;

*  the kernel's system-wide limit on the number of processes and threads, /proc/sys/kernel/threads-max, was reached (see proc(5));

*  the maximum number of PIDs, /proc/sys/kernel/pid_max, was reached (see proc(5)); or

*  the PID limit (pids.max) imposed by the cgroup "process number" (PIDs) controller was reached.


I'm not sure which of these is the case. All these limits look pretty generous to me (including inside a nix build), except the cgroup one which I don't know how to check.
