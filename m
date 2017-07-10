From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.perf fails to build on unstable
Date: Mon, 10 Jul 2017 03:45:30 +0000
Message-ID: <27270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27270
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nixos-version
17.09.git.0011f90 (Hummingbird)
```

possibly due to changes to default compiler warnings or something, because it seems to be a -Werror problem

```
util/probe-event.c: In function 'post_process_module_probe_trace_events':
util/probe-event.c:669:9: error: implicit declaration of function 'post_process_probe_trace_point' [-Werror=implicit-function-declaration]
   ret = post_process_probe_trace_point(&tevs[i].point,
         ^
util/probe-event.c:669:3: error: nested extern declaration of 'post_process_probe_trace_point' [-Werror=nested-externs]
   ret = post_process_probe_trace_point(&tevs[i].point,
   ^
cc1: all warnings being treated as errors
mv: cannot stat 'util/.probe-event.o.tmp': No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27270
