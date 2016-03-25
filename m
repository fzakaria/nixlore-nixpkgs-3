From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to make services wait on network to be up? (and other sequencing problems)
Date: Fri, 25 Mar 2016 01:32:35 +0000
Message-ID: <13944.c201099169@nixpkgs.nixlore.dev>
In-Reply-To: <13944@nixpkgs.nixlore.dev>
References: <13944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13944#issuecomment-201099169
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried looking at how other distros do it in their systemd units? Theirs seem quite a bit simpler compared to yours.

CoreOS seems to just have dependent containers depend on flannel: https://coreos.com/flannel/docs/latest/flannel-config.html

DigitalOcean seems to add a bit more: https://www.digitalocean.com/community/tutorials/how-to-install-and-configure-kubernetes-on-top-of-a-coreos-cluster with
```
Requires=etcd.service
After=etcd.service
```
and
```
[Install]
WantedBy=multi-user.target
```
CentOS seems to take advantage of notification:
```
[Unit]
Description=Flanneld overlay address etcd agent
After=network.target
After=network-online.target
Wants=network-online.target
After=etcd.service
Before=docker.service

[Service]
Type=notify
EnvironmentFile=/etc/sysconfig/flanneld
EnvironmentFile=-/etc/sysconfig/docker-network
ExecStart=/usr/bin/flanneld -etcd-endpoints=${FLANNEL_ETCD} -etcd-prefix=${FLANNEL_ETCD_KEY} $FLANNEL_OPTIONS
ExecStartPost=/usr/libexec/flannel/mk-docker-opts.sh -k DOCKER_NETWORK_OPTIONS -d /run/flannel/docker
Restart=on-failure

[Install]
WantedBy=multi-user.target
RequiredBy=docker.service
```
and have a patch to notify systemd:
``` patch
From c623d5666ef076de1b79c7b86d72a9d68847f672 Mon Sep 17 00:00:00 2001
From: Jan Chaloupka <jchaloup@redhat.com>
Date: Wed, 23 Sep 2015 09:40:46 +0200
Subject: [PATCH] Notify systemd service when server is ready to listen

---
 remote/server.go | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/remote/server.go b/remote/server.go
index a39f80c..6d6fb05 100644
--- a/remote/server.go
+++ b/remote/server.go
@@ -26,6 +26,7 @@ import (

    "github.com/coreos/flannel/Godeps/_workspace/src/github.com/coreos/etcd/pkg/transport"
    "github.com/coreos/flannel/Godeps/_workspace/src/github.com/coreos/go-systemd/activation"
+   "github.com/coreos/flannel/Godeps/_workspace/src/github.com/coreos/go-systemd/daemon"
    log "github.com/coreos/flannel/Godeps/_workspace/src/github.com/golang/glog"
    "github.com/coreos/flannel/Godeps/_workspace/src/github.com/gorilla/mux"
    "github.com/coreos/flannel/Godeps/_workspace/src/golang.org/x/net/context"
@@ -276,6 +277,8 @@ func RunServer(ctx context.Context, sm subnet.Manager, listenAddr, cafile, certf
        c <- http.Serve(l, httpLogger(r))
    }()

+   daemon.SdNotify("READY=1")
+
    select {
    case <-ctx.Done():
        l.Close()
-- 
1.9.3
```
Note you can explore these files by downloading https://rpmfind.net/linux/RPM/centos/extras/7.2.1511/x86_64/Packages/flannel-0.5.3-9.el7.x86_64.html and use `nix-shell -p rpmextract`.
