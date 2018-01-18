From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kubernetes: 1.7.9 -> 1.9.1
Date: Thu, 18 Jan 2018 06:14:56 +0000
Message-ID: <33954.c358548590@nixpkgs.nixlore.dev>
In-Reply-To: <33954@nixpkgs.nixlore.dev>
References: <33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33954#issuecomment-358548590
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the two commits from this PR on top of current master (98b35db541a Wed Jan 17 eclipse-plugins-ansi-econsole: init at 1.3.5) and `ran nix-build nixos/tests/kubernetes -A rbac -I .`. I got an error, both times I ran this:
```
machine1# [ 1178.071316] kubelet[1742]: I0117 22:56:48.946459    1742 config.go:99] Looking for [api file], have seen map[file:{}]
machine2# [ 1178.304523] kubelet[1114]: I0117 22:56:49.146572    1114 generic.go:183] GenericPLEG: Relisting
machine2# [ 1178.308840] kubelet[1114]: I0117 22:56:49.153175    1114 config.go:99] Looking for [api], have seen map[]
machine1# [ 1178.320576] kubelet[1704]: I0117 22:56:49.087860    1704 config.go:99] Looking for [api file], have seen map[file:{}]
machine1# [ 1178.116734] kube-apiserver[1079]: I0117 22:56:48.994321    1079 handler.go:160] kube-aggregator: GET "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by nonGoRestful
machine1# [ 1178.121814] kube-apiserver[1079]: I0117 22:56:48.994365    1079 pathrecorder.go:247] kube-aggregator: "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by prefix /api/
machine1# [ 1178.126070] kube-apiserver[1079]: I0117 22:56:48.994396    1079 handler.go:150] kube-apiserver: GET "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by gorestful with webservice /api/v1
machine1# [ 1178.128363] kube-apiserver[1079]: I0117 22:56:48.997994    1079 wrap.go:42] GET /api/v1/namespaces/kube-system/endpoints/kube-controller-manager: (3.928991ms) 200 [[kube-controller-manager/v1.9.1 (linux/amd64) kubernetes/3a1c944/leader-election] 192.168.1.1]
machine1# [ 1178.131345] kube-apiserver[1079]: I0117 22:56:48.999263    1079 handler.go:160] kube-aggregator: PUT "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by nonGoRestful
machine1# [ 1178.133724] kube-apiserver[1079]: I0117 22:56:48.999288    1079 pathrecorder.go:247] kube-aggregator: "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by prefix /api/
machine1# [ 1178.136221] kube-apiserver[1079]: I0117 22:56:48.999317    1079 handler.go:150] kube-apiserver: PUT "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by gorestful with webservice /api/v1
machine2# [ 1178.339793] kube-proxy[528]: I0117 22:56:49.184135     528 config.go:141] Calling handler.OnEndpointsUpdate
machine1# [ 1178.145787] kube-controller-manager[1965]: I0117 22:56:48.998251    1965 round_trippers.go:436] GET https://api.my.zyx/api/v1/namespaces/kube-system/endpoints/kube-controller-manager 200 OK in 4 milliseconds
machine1# [ 1178.148623] kube-controller-manager[1965]: I0117 22:56:49.018441    1965 graph_builder.go:601] GraphBuilder process object: v1/Endpoints, namespace kube-system, name kube-controller-manager, uid 14480d14-fbd7-11e7-b236-525400123456, event type update
machine1# [ 1178.151654] kube-controller-manager[1965]: I0117 22:56:49.021523    1965 round_trippers.go:436] PUT https://api.my.zyx/api/v1/namespaces/kube-system/endpoints/kube-controller-manager 200 OK in 22 milliseconds
machine1# [ 1178.153594] kube-controller-manager[1965]: I0117 22:56:49.021822    1965 leaderelection.go:199] successfully renewed lease kube-system/kube-controller-manager
machine1# [ 1178.155378] kubelet[1742]: I0117 22:56:49.019767    1742 generic.go:183] GenericPLEG: Relisting
machine1# [ 1178.156744] kube-proxy[1086]: I0117 22:56:49.019117    1086 config.go:141] Calling handler.OnEndpointsUpdate
machine1# [ 1178.157994] kube-apiserver[1079]: I0117 22:56:49.021116    1079 wrap.go:42] PUT /api/v1/namespaces/kube-system/endpoints/kube-controller-manager: (21.953628ms) 200 [[kube-controller-manager/v1.9.1 (linux/amd64) kubernetes/3a1c944/leader-election] 192.168.1.]
machine1# [ 1178.167633] kubelet[1742]: I0117 22:56:49.046376    1742 config.go:99] Looking for [api file], have seen map[file:{}]
machine2# [ 1178.408940] kubelet[1114]: I0117 22:56:49.253301    1114 config.go:99] Looking for [api], have seen map[]
machine1# [ 1178.420664] kubelet[1704]: I0117 22:56:49.187859    1704 config.go:99] Looking for [api file], have seen map[file:{}]
error: action timed out after -1 seconds at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
action timed out after -1 seconds at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
cleaning up
killing machine1 (pid 27482)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-kubernetes-rbac-singlenode.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/5r32c0qs8v4bqy3hy6ym3n6p1nc6kgzd-vm-test-run-kubernetes-rbac-singlenode.drv’ failed with exit code 255
error: build of ‘/nix/store/5r32c0qs8v4bqy3hy6ym3n6p1nc6kgzd-vm-test-run-kubernetes-rbac-singlenode.drv’ failed
nix-build nixos/tests/kubernetes -A rbac -I .  5.45s user 3.49s system 0% cpu 19:45.08 total
```
