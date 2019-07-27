From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 1.0.1 -> 1.2.0
Date: Sat, 27 Jul 2019 10:56:29 +0000
Message-ID: <65412.c515675310@nixpkgs.nixlore.dev>
In-Reply-To: <65412@nixpkgs.nixlore.dev>
References: <65412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65412#issuecomment-515675310
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` fails for me:

```
builder for '/nix/store/ghpzc56myn409xbx7b22kspbv2xg726b-docker-machine-kvm2-1.2.0.drv' failed with exit code 1; last 10 log lines:
        /build/go/src/k8s.io/client-go/tools/clientcmd/api (from $GOPATH)
  go/src/k8s.io/minikube/pkg/util/kubeconfig.go:33:2: cannot find package "k8s.io/client-go/tools/clientcmd/api/latest" in any of:
        /nix/store/ivsk24l5dsdlyx92mnvkp4075hzpjfpj-go-1.12.7/share/go/src/k8s.io/client-go/tools/clientcmd/api/latest (from $GOROOT)
        /build/go/src/k8s.io/client-go/tools/clientcmd/api/latest (from $GOPATH)
  go/src/k8s.io/minikube/pkg/minikube/constants/constants.go:30:2: cannot find package "k8s.io/client-go/util/homedir" in any of:
        /nix/store/ivsk24l5dsdlyx92mnvkp4075hzpjfpj-go-1.12.7/share/go/src/k8s.io/client-go/util/homedir (from $GOROOT)
        /build/go/src/k8s.io/client-go/util/homedir (from $GOPATH)
  go/src/k8s.io/minikube/pkg/util/kubernetes.go:38:2: cannot find package "k8s.io/kubernetes/cmd/kubeadm/app/constants" in any of:
        /nix/store/ivsk24l5dsdlyx92mnvkp4075hzpjfpj-go-1.12.7/share/go/src/k8s.io/kubernetes/cmd/kubeadm/app/constants (from $GOROOT)
        /build/go/src/k8s.io/kubernetes/cmd/kubeadm/app/constants (from $GOPATH)
builder for '/nix/store/mci9nxq9ccamgw4r8lw7pa72qlf5ysfg-minikube-1.2.0.drv' failed with exit code 1; last 10 log lines:
  k8s.io/minikube/pkg/minikube/logs
  k8s.io/minikube/pkg/minikube/notify
  k8s.io/minikube/pkg/minikube/tunnel
  k8s.io/minikube/third_party/go9p
  k8s.io/minikube/third_party/go9p/ufs
  k8s.io/minikube/cmd/minikube/cmd
  k8s.io/minikube/cmd/minikube
  glibPreInstallPhase
  installing
  mkdir: cannot create directory '/share': Permission denied
cannot build derivation '/nix/store/sr212h8lfpn9l1gv0yn92q32hfr78yw9-env.drv': 2 dependencies couldn't be built
```

I don't know enough about the particular builder but it seems like `$bin` isn't being set correctly.
