From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kubernetes: 1.7.9 -> 1.9.1
Date: Thu, 18 Jan 2018 07:35:15 +0000
Message-ID: <33954.c358562400@nixpkgs.nixlore.dev>
In-Reply-To: <33954@nixpkgs.nixlore.dev>
References: <33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33954#issuecomment-358562400
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same error with `nix-build nixos/tests/kubernetes -A dns -I .`
```
machine1# [ 1177.817411] kubelet[1734]: I0118 06:35:14.599854    1734 round_trippers.go:436] GET https://api.my.zyx/api/v1/pods?fieldSelector=spec.nodeName%3Dmachine1.my.zyx&limit=500&resourceVersion=0 403 Forbidden in 5 milliseconds
machine1# [ 1177.820796] kubelet[1734]: E0118 06:35:14.615350    1734 reflector.go:205] k8s.io/kubernetes/pkg/kubelet/config/apiserver.go:47: Failed to list *v1.Pod: pods is forbidden: User "apiserver-client-kubelet" cannot list pods at the cluster scope
machine1# [ 1178.098719] kubelet[1698]: I0118 06:35:14.940601    1698 config.go:99] Looking for [api file], have seen map[file:{}]
machine1# [ 1177.865278] kubelet[1734]: I0118 06:35:14.659768    1734 config.go:99] Looking for [api file], have seen map[file:{}]
machine2# [ 1178.098806] kubelet[1112]: I0118 06:35:14.960770    1112 config.go:99] Looking for [api], have seen map[]
machine1# [ 1178.198759] kubelet[1698]: I0118 06:35:15.040712    1698 config.go:99] Looking for [api file], have seen map[file:{}]
machine1# [ 1177.953699] kube-apiserver[1082]: I0118 06:35:14.748223    1082 handler.go:160] kube-aggregator: GET "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by nonGoRestful
machine1# [ 1177.955672] kube-apiserver[1082]: I0118 06:35:14.750233    1082 pathrecorder.go:247] kube-aggregator: "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by prefix /api/
machine1# [ 1177.958596] kube-apiserver[1082]: I0118 06:35:14.751720    1082 handler.go:150] kube-apiserver: GET "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by gorestful with webservice /api/v1
machine1# [ 1177.966206] kube-apiserver[1082]: I0118 06:35:14.755374    1082 wrap.go:42] GET /api/v1/namespaces/kube-system/endpoints/kube-controller-manager: (7.446756ms) 200 [[kube-controller-manager/v1.9.1 (linux/amd64) kubernetes/3a1c944/leader-election] 192.168.1.1]
machine2# [ 1178.177076] kube-proxy[531]: I0118 06:35:15.039014     531 config.go:141] Calling handler.OnEndpointsUpdate
machine1# [ 1177.969819] kube-apiserver[1082]: I0118 06:35:14.756447    1082 handler.go:160] kube-aggregator: PUT "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by nonGoRestful
machine1# [ 1178.235028] kubelet[1698]: I0118 06:35:15.076974    1698 config.go:99] Looking for [api file], have seen map[file:{}]
machine1# [ 1177.972678] kube-apiserver[1082]: I0118 06:35:14.756477    1082 pathrecorder.go:247] kube-aggregator: "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by prefix /api/
machine1# [ 1178.236714] kubelet[1698]: I0118 06:35:15.078676    1698 kubelet.go:1921] SyncLoop (housekeeping, skipped): sources aren't ready yet.
machine1# [ 1177.975052] kube-apiserver[1082]: I0118 06:35:14.756503    1082 handler.go:150] kube-apiserver: PUT "/api/v1/namespaces/kube-system/endpoints/kube-controller-manager" satisfied by gorestful with webservice /api/v1
machine1# [ 1177.977558] kube-apiserver[1082]: I0118 06:35:14.759349    1082 wrap.go:42] PUT /api/v1/namespaces/kube-system/endpoints/kube-controller-manager: (3.069384ms) 200 [[kube-controller-manager/v1.9.1 (linux/amd64) kubernetes/3a1c944/leader-election] 192.168.1.1]
machine1# [ 1177.980150] kube-proxy[1088]: I0118 06:35:14.760057    1088 config.go:141] Calling handler.OnEndpointsUpdate
machine1# [ 1177.981560] kubelet[1734]: I0118 06:35:14.759724    1734 config.go:99] Looking for [api file], have seen map[file:{}]
machine1# [ 1177.983307] kube-controller-manager[2064]: I0118 06:35:14.755601    2064 round_trippers.go:436] GET https://api.my.zyx/api/v1/namespaces/kube-system/endpoints/kube-controller-manager 200 OK in 7 milliseconds
machine1# [ 1177.985632] kube-controller-manager[2064]: I0118 06:35:14.758955    2064 graph_builder.go:601] GraphBuilder process object: v1/Endpoints, namespace kube-system, name kube-controller-manager, uid 21f12473-fc17-11e7-a2e9-525400123456, event type update
machine1# [ 1177.988147] kube-controller-manager[2064]: I0118 06:35:14.759510    2064 round_trippers.go:436] PUT https://api.my.zyx/api/v1/namespaces/kube-system/endpoints/kube-controller-manager 200 OK in 3 milliseconds
machine2# [ 1178.198684] kubelet[1112]: I0118 06:35:15.060700    1112 config.go:99] Looking for [api], have seen map[]
machine1# [ 1177.990277] kube-controller-manager[2064]: I0118 06:35:14.763013    2064 leaderelection.go:199] successfully renewed lease kube-system/kube-controller-manager
machine1# [ 1178.298694] kubelet[1698]: I0118 06:35:15.140626    1698 config.go:99] Looking for [api file], have seen map[file:{}]
machine1# [ 1178.061839] kubelet[1734]: I0118 06:35:14.856299    1734 config.go:99] Looking for [api file], have seen map[file:{}]
machine1# [ 1178.063498] kubelet[1734]: I0118 06:35:14.858002    1734 kubelet.go:1921] SyncLoop (housekeeping, skipped): sources aren't ready yet.
machine1# [ 1178.065488] kubelet[1734]: I0118 06:35:14.859721    1734 config.go:99] Looking for [api file], have seen map[file:{}]
error: action timed out after -1 seconds at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
action timed out after -1 seconds at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
cleaning up
killing machine1 (pid 20663)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-kubernetes-dns-singlenode.drv-0/vde1.ctl': Directory not empty
machine2# [ 1178.298946] kubelet[1112]: I0118 06:35:15.160802    1112 config.go:99] Looking for [api], have seen map[]
builder for ‘/nix/store/9d46cpdm16df4rrqwljx6b1xazzghg7j-vm-test-run-kubernetes-dns-singlenode.drv’ failed with exit code 255
error: build of ‘/nix/store/9d46cpdm16df4rrqwljx6b1xazzghg7j-vm-test-run-kubernetes-dns-singlenode.drv’ failed
nix-build nixos/tests/kubernetes -A dns -I .  5.56s user 3.38s system 0% cpu 19:57.85 total
```
the return code was 100 in both cases.
