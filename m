From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kubernetes: 1.7.9 -> 1.9.1
Date: Tue, 16 Jan 2018 22:15:32 +0000
Message-ID: <33954.c358125652@nixpkgs.nixlore.dev>
In-Reply-To: <33954@nixpkgs.nixlore.dev>
References: <33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33954#issuecomment-358125652
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `rbac` test for a long time with the following failure in the end:
```
machine1# [ 1082.420971] kube-apiserver[1013]: I0116 21:27:26.547088    1013 pathrecorder.go:247] kube-aggregator: "/api/v1/resourcequotas" satisfied by prefix /api/
machine1# [ 1082.422157] kube-apiserver[1013]: I0116 21:27:26.547129    1013 handler.go:150] kube-apiserver: GET "/api/v1/resourcequotas" satisfied by gorestful with webserv1
machine1# [ 1082.423348] kube-apiserver[1013]: I0116 21:27:26.548427    1013 get.go:238] Starting watch for /api/v1/resourcequotas, rv=1 labels= fields= timeout=8m15s
machine1# [ 1082.424599] kube-controller-manager[1014]: I0116 21:27:26.548675    1014 round_trippers.go:436] GET https://api.my.zyx/api/v1/resourcequotas?resourceVersion=1&ts
error: action timed out after -1 seconds at /nix/store/lp80aincldbqcdfj2bxshw4ls314lymm-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
action timed out after -1 seconds at /nix/store/lp80aincldbqcdfj2bxshw4ls314lymm-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
cleaning up
killing machine1 (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-kubernetes-rbac-singlenode.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/brq94jki7y0hnx88yimsyl6ycb4dpv6z-vm-test-run-kubernetes-rbac-singlenode.drv’ failed with exit code 255
error: build of ‘/nix/store/brq94jki7y0hnx88yimsyl6ycb4dpv6z-vm-test-run-kubernetes-rbac-singlenode.drv’ failed
```
And also `dns` took quite some time with the following failure in the end:
```
machine1# [ 1084.051487] kube-proxy[1048]: I0116 21:49:04.148737    1048 iptables.go:321] running iptables-save [-t filter]
machine1# [ 1084.056529] kube-proxy[1048]: I0116 21:49:04.172086    1048 iptables.go:321] running iptables-save [-t nat]
machine1# [ 1084.069982] kube-proxy[1048]: I0116 21:49:04.185701    1048 proxier.go:1664] Restoring iptables rules: *filter
machine1# [ 1084.071917] kube-proxy[1048]: :KUBE-SERVICES - [0:0]
machine1# [ 1084.073313] kube-proxy[1048]: :KUBE-FORWARD - [0:0]
machine1# [ 1084.074508] kube-proxy[1048]: -A KUBE-SERVICES -m comment --comment "kube-system/kube-dns:dns-tcp has no endpoints" -m tcp -p tcp -d 10.0.0.254/32 --dport 53 -jT
machine1# [ 1084.077681] kube-proxy[1048]: -A KUBE-SERVICES -m comment --comment "kube-system/kube-dns:dns has no endpoints" -m udp -p udp -d 10.0.0.254/32 --dport 53 -j REJT
error: action timed out after -1 seconds at /nix/store/lp80aincldbqcdfj2bxshw4ls314lymm-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
action timed out after -1 seconds at /nix/store/lp80aincldbqcdfj2bxshw4ls314lymm-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
cleaning up
killing machine1 (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-kubernetes-dns-singlenode.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/9sai7v94s418hnljn68a5ll3r4bnnqdf-vm-test-run-kubernetes-dns-singlenode.drv’ failed with exit code 255
error: build of ‘/nix/store/9sai7v94s418hnljn68a5ll3r4bnnqdf-vm-test-run-kubernetes-dns-singlenode.drv’ failed
```
Will be running same tests on `master` now to compare results.

P.S. I assume that test passes when exit code is `0`.
