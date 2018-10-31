From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Wed, 31 Oct 2018 13:10:42 +0000
Message-ID: <49516.c434680581@nixpkgs.nixlore.dev>
In-Reply-To: <49516@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#issuecomment-434680581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: unexpected build failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49516&attempt_id=32a527b8-6f1b-4d09-8fba-91eb31befef0)

Attempted: tests.kubernetes.rbac.singlenode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
machine1# [  260.497244] etcd[799]: sync duration of 5.138984144s, expected less than 1s
machine2# [  262.982659] kube-proxy[566]: E1031 13:10:13.223672     566 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.Service: Get https://api.my.zyx/api/v1/services?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
machine1# [  263.817675] kube-scheduler[1001]: E1031 13:10:16.469783    1001 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.StatefulSet: Get https://api.my.zyx/apis/apps/v1/statefulsets?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: i/o timeout
machine1# [  260.651282] etcd[827]: read-only range request "key:\"/registry/controllers\" range_end:\"/registry/controllert\" count_only:true " took too long (260.04143ms) to execute
machine1# [  265.552769] etcd[827]: sync duration of 4.747217313s, expected less than 1s
machine1# [  265.559326] kube-scheduler[1039]: E1031 13:10:18.589977    1039 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.ReplicationController: Get https://api.my.zyx/api/v1/replicationcontrollers?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: i/o timeout
machine2# [  262.327630] kube-proxy[590]: E1031 13:10:17.945579     590 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.Service: Get https://api.my.zyx/api/v1/services?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
machine2# [  262.356909] kube-proxy[590]: E1031 13:10:17.953584     590 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.Endpoints: Get https://api.my.zyx/api/v1/endpoints?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
machine1# [  265.617370] kube-controller-manager[1042]: E1031 13:10:20.846643    1042 leaderelection.go:252] error retrieving resource lock kube-system/kube-controller-manager: Get https://api.my.zyx/api/v1/namespaces/kube-system/endpoints/kube-controller-manager?timeout=10s: net/http: request canceled while waiting for connection (Client.Timeout exceeded while awaiting headers)
machine2# [  262.475683] kube-proxy[590]: E1031 13:10:19.849634     590 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.Endpoints: Get https://api.my.zyx/api/v1/endpoints?limit=500&resourceVersion=0: dial tcp 192.168.1.1:443: connect: connection refused
```
