From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsjail: 2.1 -> 2.2
Date: Sat, 04 Nov 2017 19:08:55 +0000
Message-ID: <31257.c341922246@nixpkgs.nixlore.dev>
In-Reply-To: <31257@nixpkgs.nixlore.dev>
References: <31257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31257#issuecomment-341922246
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ ./result/bin/nsjail -Me --chroot / --disable_proc -- $(which echo) "Nope"
[2017-11-04T20:00:34+0100] Mode: STANDALONE_EXECVE
[2017-11-04T20:00:34+0100] Jail parameters: hostname:'NSJAIL', chroot:'/', process:'/run/current-system/sw/bin/echo', bind:[::]:0, max_conns_per_ip:0, time_limit:0, personality:0, daemonize:false, clone_newnet:true, clone_newuser:true, clone_newns:true, clone_newpid:true, clone_newipc:true, clonew_newuts:true, clone_newcgroup:true, keep_caps:false, tmpfs_size:4194304, disable_no_new_privs:false, max_cpus:0
[2017-11-04T20:00:34+0100] Mount point: src:'/' dst:'/' type:'' flags:MS_RDONLY|MS_BIND|MS_REC|MS_PRIVATE|0 options:'' isDir:true
[2017-11-04T20:00:34+0100] Uid map: inside_uid:1000 outside_uid:1000 count:1 newuidmap:false
[2017-11-04T20:00:34+0100] Gid map: inside_gid:100 outside_gid:100 count:1 newgidmap:false
[2017-11-04T20:00:34+0100] Executing '/run/current-system/sw/bin/echo' for '[STANDALONE_MODE]'
Nope
```
