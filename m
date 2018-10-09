From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.12.0 -> 1.12.1
Date: Tue, 09 Oct 2018 16:17:30 +0000
Message-ID: <48103.c428256234@nixpkgs.nixlore.dev>
In-Reply-To: <48103@nixpkgs.nixlore.dev>
References: <48103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48103#issuecomment-428256234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48103&attempt_id=1d9fa59d-25da-4b69-84b9-1a34678b9c5b)

Attempted: tests.kubernetes.rbac.singlenode, tests.kubernetes.dns.singlenode, tests.kubernetes.rbac.multinode, tests.kubernetes.dns.multinode

Partial log (click to expand)
```
machine1# [ 1794.524793] kubelet[1464]: E1009 16:17:27.687748    1464 kubelet.go:2236] node "machine1.my.zyx" not found
machine1# [ 1794.638533] kube-scheduler[927]: E1009 16:17:27.751973     927 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.StorageClass: Get https://api.my.zyx/apis/storage.k8s.io/v1/storageclasses?limit=500&resourceVersion=0: net/http: TLS handshake timeout
machine1# [ 1794.742616] kube-proxy[925]: E1009 16:17:27.905491     925 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.Endpoints: Get https://api.my.zyx/api/v1/endpoints?limit=500&resourceVersion=0: net/http: TLS handshake timeout
machine1# [ 1794.849948] kubelet[1464]: E1009 16:17:27.940995    1464 kubelet_node_status.go:92] Unable to register node "machine1.my.zyx" with API server: Post https://api.my.zyx/api/v1/nodes: net/http: TLS handshake timeout
machine1# [ 1794.897946] kubelet[1464]: E1009 16:17:27.966044    1464 kubelet.go:2236] node "machine1.my.zyx" not found
machine1# [ 1795.076773] kube-scheduler[927]: E1009 16:17:28.238535     927 reflector.go:134] k8s.io/client-go/informers/factory.go:131: Failed to list *v1.StatefulSet: Get https://api.my.zyx/apis/apps/v1/statefulsets?limit=500&resourceVersion=0: net/http: TLS handshake timeout
machine1# [ 1795.102911] kubelet[1464]: E1009 16:17:28.264819    1464 kubelet.go:2236] node "machine1.my.zyx" not found
machine1# [ 1795.300902] kubelet[1464]: E1009 16:17:28.463830    1464 kubelet.go:2236] node "machine1.my.zyx" not found
building of '/nix/store/y4fmlcxrv9fl1z0xda413lcd0cfdax11-vm-test-run-kubernetes-rbac-singlenode.drv' timed out after 1800 seconds
error: build of '/nix/store/9y72q7ckj2lsxj5mka97ysdliwd78k3s-vm-test-run-kubernetes-rbac-multinode.drv', '/nix/store/k333q29b5dh8n460i0yliz368fcynw5v-vm-test-run-kubernetes-dns-multinode.drv', '/nix/store/r2j2mvjamjjk6z3bk9knxp629nw5xkj5-vm-test-run-kubernetes-dns-singlenode.drv', '/nix/store/y4fmlcxrv9fl1z0xda413lcd0cfdax11-vm-test-run-kubernetes-rbac-singlenode.drv' failed
```
