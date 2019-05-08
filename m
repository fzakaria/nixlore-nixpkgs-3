From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 239.20190219 -> 241.20190221
Date: Wed, 08 May 2019 07:45:04 +0000
Message-ID: <56184.c490384534@nixpkgs.nixlore.dev>
In-Reply-To: <56184@nixpkgs.nixlore.dev>
References: <56184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56184#issuecomment-490384534
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did run a nixpkgs release build of v241 + the two patches that I mentioned above (a07cf200bee043b7042cf73ee399b2c5bbac0712 / https://github.com/andir/nixpkgs/tree/nixos-v241).

Looking at the results of my hydra build (https://hydra.h4ck.space/jobset/nixpkgs/systemd-241-full ipv6-only, sorry) it doesn't look too bad.

The failing tests are below. I am not entirely convinced that those really fail because of systemd. That is something I want to verify in the coming days.

I did a brief rebase for v242 but so far it stops very early in some meson scripts. Probably nothing big just have to sit down and take a bit of time for that. My WIP there can be seen at https://github.com/andir/systemd/tree/nixos-v242

```
Failed 	157887 	tests.ceph.x86_64-linux 	17h ago 	vm-test-run-All-in-one-basic-ceph-cluster 	x86_64-linux
Failed 	157979 	tests.gdk-pixbuf.x86_64-linux 	17h ago 	vm-test-run-gdk-pixbuf 	x86_64-linux
Dependency failed 	157815 	tests.minio.x86_64-linux 	17h ago 	vm-test-run-minio 	x86_64-linux
Failed 	157875 	tests.neo4j.x86_64-linux 	17h ago 	vm-test-run-neo4j 	x86_64-linux
Failed 	157703 	tests.ostree.x86_64-linux 	17h ago 	vm-test-run-ostree 	x86_64-linux
Failed 	157956 	tests.slurm.x86_64-linux 	17h ago 	vm-test-run-slurm 	x86_64-linux
Failed 	157899 	tests.flatpak.x86_64-linux 	15h ago 	vm-test-run-flatpak 	x86_64-linux
Failed 	157754 	tests.gocd-agent.x86_64-linux 	17h ago 	vm-test-run-gocd-agent 	x86_64-linux
Failed 	157938 	tests.kubernetes.dns.multinode.x86_64-linux 	17h ago 	vm-test-run-kubernetes-dns-multinode 	x86_64-linux
Failed 	157830 	tests.kubernetes.dns.singlenode.x86_64-linux 	17h ago 	vm-test-run-kubernetes-dns-singlenode 	x86_64-linux
Failed 	157740 	tests.kubernetes.rbac.multinode.x86_64-linux 	17h ago 	vm-test-run-kubernetes-rbac-multinode 	x86_64-linux
Failed 	157838 	tests.kubernetes.rbac.singlenode.x86_64-linux 	17h ago 	vm-test-run-kubernetes-rbac-singlenode 	x86_64-linux
Dependency failed 	157701 	tests.mesos.x86_64-linux 	17h ago 	vm-test-run-mesos 	x86_64-linux
Failed 	157688 	tests.mysqlReplication.x86_64-linux 	17h ago 	vm-test-run-mysql-replication 	x86_64-linux
Dependency failed 	157755 	tests.postgis.x86_64-linux 	17h ago 	vm-test-run-postgis 	x86_64-linux
Failed 	157735 	tests.prometheus-exporters.x86_64-linux 	16h ago 	vm-test-run-prometheus-exporters 	x86_64-linux
Failed 	157686 	tests.radicale.x86_64-linux 	17h ago 	vm-test-run-radicale 	x86_64-linux
Failed 	157819 	tests.taskserver.x86_64-linux 	17h ago 	vm-test-run-taskserver 	x86_64-linux
```
