From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: 0.14.0 -> 0.15.0
Date: Fri, 15 Jan 2016 01:26:23 +0000
Message-ID: <12323.c171837289@nixpkgs.nixlore.dev>
In-Reply-To: <12323@nixpkgs.nixlore.dev>
References: <12323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12323#issuecomment-171837289
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I added `acl` as a new build input, and tested locally:

``````
[kragniz@lambda-loli:~]$ rkt version
rkt version 0.15.0
appc version 0.7.4

[kragniz@lambda-loli:~]$ sudo rkt --insecure-options=image run docker://redis
rkt: using image from file /nix/store/40pkls3v31pn40rgkf440xl0qrxpv6v3-rkt-0.15.0/bin/stage1-coreos.aci
rkt: remote fetching from URL "docker://redis"
Downloading sha256:81cc5f26a6a: [==============================] 51.4 MB/51.4 MB
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
Downloading sha256:d43cb752619: [==============================] 2.04 KB/2.04 KB
Downloading sha256:861e96e7ae1: [==============================] 6.51 MB/6.51 MB
Downloading sha256:7fae3dcea8a: [==============================] 115 KB/115 KB 
Downloading sha256:b46c28ddbe0: [==============================] 808 KB/808 KB 
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
Downloading sha256:2d50fb4bcfa: [==============================] 2.99 MB/2.99 MB
Downloading sha256:c8fc9e7dfb8: [==============================] 98 B/98 B
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
Downloading sha256:a1a961e320b: [==============================] 196 B/196 B
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
Downloading sha256:a3ed95caeb0: [==============================] 32 B/32 B
run: group "rkt" not found, will use default gid when rendering images
Warning: error setting journal ACLs, you'll need root to read the pod journal: group "rkt" not foundWarning: libsystemd not found even though systemd is running. Cgroup limits set by the environment (e.g. a systemd service) won't be enforced.
rkt: warning: no volume specified for mount point "volume-data", implicitly creating an "empty" volume. This volume will be removed when the pod is garbage-collected.
Continuing with per-app isolators disabled: could not determine if we're running from a unit file: unable to open a handle to libsystemd
[730222.697576] entrypoint.sh[4]: 4:C 15 Jan 01:21:22.616 # Warning: no config file specified, using the default config. In order to specify a config file use redis-server /path/to/redis.conf
[730222.698165] entrypoint.sh[4]: 4:M 15 Jan 01:21:22.616 # You requested maxclients of 10000 requiring at least 10032 max file descriptors.
[730222.698371] entrypoint.sh[4]: 4:M 15 Jan 01:21:22.616 # Redis can't set maximum open files to 10032 because of OS error: Operation not permitted.
[730222.698560] entrypoint.sh[4]: 4:M 15 Jan 01:21:22.616 # Current maximum open files is 4096. maxclients has been reduced to 4064 to compensate for low ulimit. If you need higher maxclients increase 'ulimit -n'.
[730222.698779] entrypoint.sh[4]: _._
[730222.698959] entrypoint.sh[4]: _.-``__ ''-._
[730222.699163] entrypoint.sh[4]: _.-``    `.  `_.  ''-._           Redis 3.0.6 (00000000/0) 64 bit
[730222.699340] entrypoint.sh[4]: .-`` .-```.  ```\/    _.,_ ''-._
[730222.699514] entrypoint.sh[4]: (    '      ,       .-`  | `,    )     Running in standalone mode
[730222.699688] entrypoint.sh[4]: |`-._`-...-` __...-.``-._|'` _.-'|     Port: 6379
[730222.699865] entrypoint.sh[4]: |    `-._   `._    /     _.-'    |     PID: 4
[730222.700045] entrypoint.sh[4]: `-._    `-._  `-./  _.-'    _.-'
[730222.700219] entrypoint.sh[4]: |`-._`-._    `-.__.-'    _.-'_.-'|
[730222.700392] entrypoint.sh[4]: |    `-._`-._        _.-'_.-'    |           http://redis.io
[730222.700572] entrypoint.sh[4]: `-._    `-._`-.__.-'_.-'    _.-'
[730222.700745] entrypoint.sh[4]: |`-._`-._    `-.__.-'    _.-'_.-'|
[730222.700915] entrypoint.sh[4]: |    `-._`-._        _.-'_.-'    |
[730222.701097] entrypoint.sh[4]: `-._    `-._`-.__.-'_.-'    _.-'
[730222.701269] entrypoint.sh[4]: `-._    `-.__.-'    _.-'
[730222.701445] entrypoint.sh[4]: `-._        _.-'
[730222.701617] entrypoint.sh[4]: `-.__.-'
[730222.701788] entrypoint.sh[4]: 4:M 15 Jan 01:21:22.617 # WARNING: The TCP backlog setting of 511 cannot be enforced because /proc/sys/net/core/somaxconn is set to the lower value of 128.
[730222.701959] entrypoint.sh[4]: 4:M 15 Jan 01:21:22.617 # Server started, Redis version 3.0.6
[730222.702162] entrypoint.sh[4]: 4:M 15 Jan 01:21:22.617 # WARNING overcommit_memory is set to 0! Background save may fail under low memory condition. To fix this issue add 'vm.overcommit_memory = 1' to /etc/sysctl.conf and then reboot or run the command 'sysctl vm.overcommit_memory=1' for this to take effect.
[730222.702339] entrypoint.sh[4]: 4:M 15 Jan 01:21:22.617 # WARNING you have Transparent Huge Pages (THP) support enabled in your kernel. This will create latency and memory usage issues with Redis. To fix this issue run the command 'echo never > /sys/kernel/mm/transparent_hugepage/enabled' as root, and add it to your /etc/rc.local in order to retain the setting after a reboot. Redis must be restarted after THP is disabled.
[730222.702520] entrypoint.sh[4]: 4:M 15 Jan 01:21:22.617 * The server is now ready to accept connections on port 6379
^]^]Container rkt-6ff34772-952b-473b-8853-ef307b813ef8 terminated by signal KILL.
``````
