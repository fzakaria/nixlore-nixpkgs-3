From: "EdPrado4" <EdPrado4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start docker service on nix vagrant VM
Date: Tue, 13 Nov 2018 13:59:59 +0000
Message-ID: <49904.c438275360@nixpkgs.nixlore.dev>
In-Reply-To: <49904@nixpkgs.nixlore.dev>
References: <49904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49904#issuecomment-438275360
X-GitHub-Login: EdPrado4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so... with enabled `dockerd` and your user being part of the `docker` group the most obvious causes can be excluded
>
> So, the `nixbox` is the one from here, right? https://github.com/nix-community/nixbox
>
> I'll see if I have sufficient time on one of the next weekends to have a closer look at this, then we'll see how we proceed ok? :)

Thank you very much. Indeed i'm using `nixos/nixos-18.03-i686` machine, my dockerd service apparently works but throws some warnings:
```
[nix-shell:~]$ sudo dockerd
INFO[2018-11-13T13:54:32.536125755Z] libcontainerd: started new docker-containerd process  pid=3129
INFO[2018-11-13T13:54:32.536973008Z] parsed scheme: "unix"                         module=grpc
INFO[2018-11-13T13:54:32.537555903Z] scheme "unix" not registered, fallback to default scheme  module=grpc
INFO[2018-11-13T13:54:32.538067869Z] ccResolverWrapper: sending new addresses to cc: [{unix:///var/run/docker/containerd/docker-containerd.sock 0  <nil>}]  module=grpc
INFO[2018-11-13T13:54:32.538527787Z] ClientConn switching balancer to "pick_first"  module=grpc
INFO[2018-11-13T13:54:32.538987816Z] pickfirstBalancer: HandleSubConnStateChange: 0x1522b7b0, CONNECTING  module=grpc
INFO[0000] starting containerd                           revision=.m version=v1.0.2
INFO[0000] loading plugin "io.containerd.content.v1.content"...  type=io.containerd.content.v1
INFO[0000] loading plugin "io.containerd.snapshotter.v1.btrfs"...  type=io.containerd.snapshotter.v1
WARN[0000] failed to load plugin io.containerd.snapshotter.v1.btrfs  error="path /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.btrfs must be a btrfs filesystem to be used with the btrfs snapshotter"
INFO[0000] loading plugin "io.containerd.snapshotter.v1.aufs"...  type=io.containerd.snapshotter.v1
WARN[0000] failed to load plugin io.containerd.snapshotter.v1.aufs  error="modprobe aufs failed: "modprobe: FATAL: Module aufs not found in directory /run/current-system/kernel-modules/lib/modules/4.14.78\n": exit status 1"
INFO[0000] loading plugin "io.containerd.snapshotter.v1.native"...  type=io.containerd.snapshotter.v1
INFO[0000] loading plugin "io.containerd.snapshotter.v1.overlayfs"...  type=io.containerd.snapshotter.v1
INFO[0000] loading plugin "io.containerd.snapshotter.v1.zfs"...  type=io.containerd.snapshotter.v1
WARN[0000] failed to load plugin io.containerd.snapshotter.v1.zfs  error="path /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.zfs must be a zfs filesystem to be used with the zfs snapshotter"
INFO[0000] loading plugin "io.containerd.metadata.v1.bolt"...  type=io.containerd.metadata.v1
WARN[0000] could not use snapshotter aufs in metadata plugin  error="modprobe aufs failed: "modprobe: FATAL: Module aufs not found in directory /run/current-system/kernel-modules/lib/modules/4.14.78\n": exit status 1"
WARN[0000] could not use snapshotter zfs in metadata plugin  error="path /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.zfs must be a zfs filesystem to be used with the zfs snapshotter"
WARN[0000] could not use snapshotter btrfs in metadata plugin  error="path /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.btrfs must be a btrfs filesystem to be used with the btrfs snapshotter"
INFO[0000] loading plugin "io.containerd.differ.v1.walking"...  type=io.containerd.differ.v1
INFO[0000] loading plugin "io.containerd.gc.v1.scheduler"...  type=io.containerd.gc.v1
INFO[0000] loading plugin "io.containerd.service.v1.containers-service"...  type=io.containerd.service.v1
INFO[0000] loading plugin "io.containerd.service.v1.content-service"...  type=io.containerd.service.v1
INFO[0000] loading plugin "io.containerd.service.v1.diff-service"...  type=io.containerd.service.v1
INFO[0000] loading plugin "io.containerd.service.v1.images-service"...  type=io.containerd.service.v1
INFO[0000] loading plugin "io.containerd.service.v1.leases-service"...  type=io.containerd.service.v1
INFO[0000] loading plugin "io.containerd.service.v1.namespaces-service"...  type=io.containerd.service.v1
INFO[0000] loading plugin "io.containerd.service.v1.snapshots-service"...  type=io.containerd.service.v1
INFO[0000] loading plugin "io.containerd.monitor.v1.cgroups"...  type=io.containerd.monitor.v1
INFO[0000] loading plugin "io.containerd.runtime.v1.linux"...  type=io.containerd.runtime.v1
INFO[0000] loading plugin "io.containerd.service.v1.tasks-service"...  type=io.containerd.service.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.containers"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.content"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.diff"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.events"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.healthcheck"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.images"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.leases"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.namespaces"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.snapshots"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.tasks"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.version"...  type=io.containerd.grpc.v1
INFO[0000] loading plugin "io.containerd.grpc.v1.introspection"...  type=io.containerd.grpc.v1
INFO[0000] serving...                                    address="/var/run/docker/containerd/docker-containerd-debug.sock"
INFO[0000] serving...                                    address="/var/run/docker/containerd/docker-containerd.sock"
INFO[0000] containerd successfully booted in 0.018054s  
INFO[2018-11-13T13:54:32.572883441Z] pickfirstBalancer: HandleSubConnStateChange: 0x1522b7b0, READY  module=grpc
INFO[2018-11-13T13:54:32.574572173Z] parsed scheme: "unix"                         module=grpc
INFO[2018-11-13T13:54:32.574594446Z] scheme "unix" not registered, fallback to default scheme  module=grpc
INFO[2018-11-13T13:54:32.574636550Z] ccResolverWrapper: sending new addresses to cc: [{unix:///var/run/docker/containerd/docker-containerd.sock 0  <nil>}]  module=grpc
INFO[2018-11-13T13:54:32.574647968Z] ClientConn switching balancer to "pick_first"  module=grpc
INFO[2018-11-13T13:54:32.574673146Z] pickfirstBalancer: HandleSubConnStateChange: 0x1522bde0, CONNECTING  module=grpc
INFO[2018-11-13T13:54:32.574840908Z] pickfirstBalancer: HandleSubConnStateChange: 0x1522bde0, READY  module=grpc
INFO[2018-11-13T13:54:32.578322148Z] [graphdriver] using prior storage driver: overlay2 
INFO[2018-11-13T13:54:32.582353318Z] Graph migration to content-addressability took 0.00 seconds 
WARN[2018-11-13T13:54:32.583653553Z] Your kernel does not support cgroup rt period 
WARN[2018-11-13T13:54:32.584854236Z] Your kernel does not support cgroup rt runtime 
INFO[2018-11-13T13:54:32.587233712Z] parsed scheme: "unix"                         module=grpc
INFO[2018-11-13T13:54:32.588175287Z] scheme "unix" not registered, fallback to default scheme  module=grpc
INFO[2018-11-13T13:54:32.589567397Z] ccResolverWrapper: sending new addresses to cc: [{unix:///var/run/docker/containerd/docker-containerd.sock 0  <nil>}]  module=grpc
INFO[2018-11-13T13:54:32.590517786Z] ClientConn switching balancer to "pick_first"  module=grpc
INFO[2018-11-13T13:54:32.591075252Z] pickfirstBalancer: HandleSubConnStateChange: 0x1533a970, CONNECTING  module=grpc
INFO[2018-11-13T13:54:32.592166176Z] pickfirstBalancer: HandleSubConnStateChange: 0x1533a970, READY  module=grpc
INFO[2018-11-13T13:54:32.592888327Z] Loading containers: start.                   
INFO[2018-11-13T13:54:32.797701018Z] Default bridge (docker0) is assigned with an IP address 172.17.0.0/16. Daemon option --bip can be used to set a preferred IP address 
INFO[2018-11-13T13:54:32.877057961Z] Loading containers: done.                    
WARN[2018-11-13T13:54:32.902162964Z] failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc5+dev
spec: 1.0.0
 
INFO[2018-11-13T13:54:32.905779248Z] Docker daemon                                 commit=e68fc7a215d7133c34aa18e3b72b4a21fd0c6136 graphdriver(s)=overlay2 version=18.06.1-ce
INFO[2018-11-13T13:54:32.912157575Z] Daemon has completed initialization          
INFO[2018-11-13T13:54:32.942552036Z] API listen on /var/run/docker.sock 
```
Thank you for all your support
