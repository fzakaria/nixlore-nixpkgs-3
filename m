From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 12:28:24 +0000
Message-ID: <41884.c396571403@nixpkgs.nixlore.dev>
In-Reply-To: <41884@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#issuecomment-396571403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41884&attempt_id=6ba6109d-6001-4af8-a936-84967ae58b2c)

Attempted: tests.kubernetes.dns.singlenode, tests.kubernetes.dns.multinode, tests.kubernetes.rbac.singlenode, tests.kubernetes.rbac.multinode

Partial log (click to expand)
```
machine1# [  616.304952] etcd[738]: read-only range request "key:\"/registry/services/endpoints/kube-system/kube-controller-manager\" " took too long (334.078493ms) to execute
machine1: exit status 1
machine1: output: ;; connection timed out; no servers could be reached
error: command `host redis.default.svc.cluster.local' did not succeed (exit code 1)
command `host redis.default.svc.cluster.local' did not succeed (exit code 1)
cleaning up
killing machine1 (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
builder for '/nix/store/gjjj6qjx8f47d0lz8pbk9w3iaj2xgqvc-vm-test-run-kubernetes-dns-singlenode.drv' failed with exit code 255
error: build of '/nix/store/gjjj6qjx8f47d0lz8pbk9w3iaj2xgqvc-vm-test-run-kubernetes-dns-singlenode.drv', '/nix/store/pd93zr4gkkwq7dwkihpny1vkvlf23bdp-vm-test-run-kubernetes-rbac-multinode.drv' failed
```
