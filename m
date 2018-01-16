From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kubernetes: 1.7.9 -> 1.9.1
Date: Tue, 16 Jan 2018 22:32:44 +0000
Message-ID: <33954.c358130310@nixpkgs.nixlore.dev>
In-Reply-To: <33954@nixpkgs.nixlore.dev>
References: <33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33954#issuecomment-358130310
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rbac` test on `master` gives no error - here is the end of the stdout:

```
machine1# [  666.179324] kubelet[1455]: I0116 22:26:31.283127    1455 generic.go:182] GenericPLEG: Relisting
machine1# [  666.184917] dockerd[901]: time="2018-01-16T22:26:31.319811155Z" level=warning msg="unknown container" container=907a9d0b7cc03c69f3840d141b72b2928757edb55b9631a6y
machine1# [  666.191117] kubelet[1455]: I0116 22:26:31.323034    1455 server.go:794] GET /cri/exec/shK4aP2A: (270.364529ms) hijacked [[kubectl/v1.7.9+7f63532e4ff4f (linux/am]
machine1: exit status 1
collecting coverage data
machine1: running command: test -e /sys/kernel/debug/gcov
machine1# [  666.193438] kube-apiserver[996]: E0116 22:26:31.324203     996 proxy.go:199] Error proxying data from client to backend: write tcp 192.168.1.1:56668->192.168.1.e
machine1: exit status 1
syncing
machine1: running command: sync
machine1# [  666.198385] kube-apiserver[996]: I0116 22:26:31.324481     996 wrap.go:42] POST /api/v1/namespaces/default/pods/kubectl/exec?command=kubectl&command=delete&comm]
machine1: exit status 0
test script finished in 667.18s
cleaning up
killing machine1 (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-kubernetes-rbac-singlenode.drv-0/vde1.ctl': Directory not empty
/nix/store/pk67nb0fdqm027nf0dimraisb1vdmixn-vm-test-run-kubernetes-rbac-multinode
/nix/store/khz2sj56jcyq1aj50rwq5lapg02x4g7l-vm-test-run-kubernetes-rbac-singlenode
```

`dns` on `master` also gives no error - here is the end of stdout:

```
machine1# [  109.500882] kubelet[1476]: I0116 22:33:32.636713    1476 server.go:794] GET /cri/exec/Jf46yACz: (1.342959231s) hijacked [[kubectl/v1.7.9+7f63532e4ff4f (linux/am]
machine1# [  109.586333] kube-apiserver[1029]: I0116 22:33:32.722066    1029 wrap.go:42] POST /api/v1/namespaces/default/pods/probe/exec?command=%2Fbin%2Fhost&command=redis.]
machine1# [  109.626825] kube-apiserver[1029]: I0116 22:33:32.762798    1029 wrap.go:42] GET /api/v1/namespaces/kube-system/endpoints/kube-controller-manager: (174.38194ms) ]
machine1: exit status 0
collecting coverage data
machine1: running command: test -e /sys/kernel/debug/gcov
machine1: exit status 1
syncing
machine1: running command: sync
machine1# [  109.668227] kube-controller-manager[1034]: I0116 22:33:32.804238    1034 round_trippers.go:405] GET https://api.my.zyx/api/v1/namespaces/kube-system/endpoints/ks
machine1# [  109.678463] kubelet[1476]: I0116 22:33:32.814565    1476 config.go:101] Looking for [api file], have seen map[file:{} api:{}]
machine1# [  109.680205] kubelet[1476]: I0116 22:33:32.816315    1476 kubelet.go:1959] SyncLoop (housekeeping)
machine1# [  109.717406] dhcpcd[869]: vethb65ee3fc: no IPv6 Routers available
machine1# [  109.743463] kube-apiserver[1029]: I0116 22:33:32.876495    1029 handler.go:160] kube-aggregator: PUT "/api/v1/namespaces/kube-system/endpoints/kube-controller-ml
machine1# [  109.745526] kube-apiserver[1029]: I0116 22:33:32.876524    1029 pathrecorder.go:247] kube-aggregator: "/api/v1/namespaces/kube-system/endpoints/kube-controller-/
machine1# [  109.747288] kube-apiserver[1029]: I0116 22:33:32.876542    1029 handler.go:150] kube-apiserver: PUT "/api/v1/namespaces/kube-system/endpoints/kube-controller-ma1
machine1: exit status 0
test script finished in 110.59s
cleaning up
killing machine1 (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-kubernetes-dns-singlenode.drv-0/vde1.ctl': Directory not empty
/nix/store/a6lw5fgdpicmf0nd9ja6m25cazr9h7g4-vm-test-run-kubernetes-dns-multinode
/nix/store/19ws0gsprrjrd3jxrvw1wb86156h0idx-vm-test-run-kubernetes-dns-singlenode
```

One observation - with kubernetes 1.9.1 tests run much much longer. Perhaps some behavior changed in the new kubernetes version? Hope it is not necessarily wrong, but in this case tests have to be changed. Will try to figure out how exactly those tests work.
