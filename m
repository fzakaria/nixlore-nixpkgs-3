From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.11.3 -> 1.11.4
Date: Sat, 27 Oct 2018 18:11:40 +0000
Message-ID: <49297.c433643089@nixpkgs.nixlore.dev>
In-Reply-To: <49297@nixpkgs.nixlore.dev>
References: <49297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49297#issuecomment-433643089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: unexpected build failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49297&attempt_id=3c8b7a8d-ca7e-46f2-b874-16044620cdd4)

Attempted: tests.kubernetes.rbac.singlenode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
machine1: running command: kubectl get node machine1.my.zyx | grep -w Ready
machine1: running command: kubectl get node machine1.my.zyx | grep -w Ready
machine2# [  249.271583] kube-proxy[603]: E1027 18:10:46.126968     603 reflector.go:205] k8s.io/kubernetes/pkg/client/informers/informers_generated/internalversion/factory.go:129: Failed to list *core.Service: Get https://api.my.zyx/api/v1/services?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
machine2# [  249.963952] kube-proxy[606]: E1027 18:10:46.151223     606 reflector.go:205] k8s.io/kubernetes/pkg/client/informers/informers_generated/internalversion/factory.go:129: Failed to list *core.Service: Get https://api.my.zyx/api/v1/services?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
machine1# [  256.053298] kube-controller-manager[1038]: E1027 18:10:47.080354    1038 leaderelection.go:234] error retrieving resource lock kube-system/kube-controller-manager: Get https://api.my.zyx/api/v1/namespaces/kube-system/endpoints/kube-controller-manager: dial tcp 192.168.1.1:443: i/o timeout
machine1# [  256.133629] etcd[821]: sync duration of 2.212183112s, expected less than 1s
machine2# [  252.101312] kube-proxy[606]: E1027 18:10:46.806589     606 reflector.go:205] k8s.io/kubernetes/pkg/client/informers/informers_generated/internalversion/factory.go:129: Failed to list *core.Endpoints: Get https://api.my.zyx/api/v1/endpoints?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
machine2# [  252.281078] kube-proxy[606]: E1027 18:10:48.471799     606 reflector.go:205] k8s.io/kubernetes/pkg/client/informers/informers_generated/internalversion/factory.go:129: Failed to list *core.Service: Get https://api.my.zyx/api/v1/services?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
machine2# [  250.918804] kube-proxy[606]: E1027 18:10:48.472376     606 reflector.go:205] k8s.io/kubernetes/pkg/client/informers/informers_generated/internalversion/factory.go:129: Failed to list *core.Endpoints: Get https://api.my.zyx/api/v1/endpoints?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
machine1# [  256.254487] kube-proxy[1039]: E1027 18:10:48.277638    1039 event.go:212] Unable to write event: 'Post https://api.my.zyx/api/v1/namespaces/default/events: dial tcp 192.168.1.1:443: i/o timeout' (may retry after sleeping)
```
