From: "00-matt" <00-matt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-machine-kvm2: Build fails
Date: Thu, 26 Sep 2019 09:57:52 +0000
Message-ID: <69499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69499
X-GitHub-Login: 00-matt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building the package `docker-machine-kvm2` fails.

**To Reproduce**
Steps to reproduce the behavior:
1. `niv-env -i docker-machine-kvm2`

**Expected behavior**
The package builds and installs without an error.

**Additional context**
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
installing 'docker-machine-kvm2-1.2.0'
these derivations will be built:
  /nix/store/y4q382a7y8v0xv4prc2kwd4bwd7ib6pv-docker-machine-kvm2-1.2.0.drv
building '/nix/store/y4q382a7y8v0xv4prc2kwd4bwd7ib6pv-docker-machine-kvm2-1.2.0.drv'...
unpacking sources
unpacking source archive /nix/store/h373cp225y672xrcv813w48wiybl6c5x-source
source root is source
patching sources
configuring
building
go/src/k8s.io/minikube/pkg/minikube/constants/constants.go:27:2: cannot find package "github.com/blang/semver" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/blang/semver (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/blang/semver (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/translate/translate.go:24:2: cannot find package "github.com/cloudfoundry-attic/jibber_jabber" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/cloudfoundry-attic/jibber_jabber (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/cloudfoundry-attic/jibber_jabber (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/utils.go:33:2: cannot find package "github.com/docker/go-units" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/docker/go-units (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/docker/go-units (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/kvm/kvm.go:32:2: cannot find package "github.com/docker/machine/libmachine/drivers" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/docker/machine/libmachine/drivers (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/docker/machine/libmachine/drivers (from $GOPATH)
go/src/k8s.io/minikube/cmd/drivers/kvm/main.go:25:2: cannot find package "github.com/docker/machine/libmachine/drivers/plugin" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/docker/machine/libmachine/drivers/plugin (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/docker/machine/libmachine/drivers/plugin (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/kvm/gpu.go:30:2: cannot find package "github.com/docker/machine/libmachine/log" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/docker/machine/libmachine/log (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/docker/machine/libmachine/log (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/drivers.go:27:2: cannot find package "github.com/docker/machine/libmachine/mcnflag" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/docker/machine/libmachine/mcnflag (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/docker/machine/libmachine/mcnflag (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/drivers.go:28:2: cannot find package "github.com/docker/machine/libmachine/mcnutils" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/docker/machine/libmachine/mcnutils (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/docker/machine/libmachine/mcnutils (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/drivers.go:29:2: cannot find package "github.com/docker/machine/libmachine/ssh" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/docker/machine/libmachine/ssh (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/docker/machine/libmachine/ssh (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/kvm/kvm.go:34:2: cannot find package "github.com/docker/machine/libmachine/state" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/docker/machine/libmachine/state (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/docker/machine/libmachine/state (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/drivers.go:30:2: cannot find package "github.com/golang/glog" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/golang/glog (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/golang/glog (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/utils.go:35:2: cannot find package "github.com/hashicorp/go-retryablehttp" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/hashicorp/go-retryablehttp (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/hashicorp/go-retryablehttp (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/downloader.go:26:2: cannot find package "github.com/jimmidyson/go-download" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/jimmidyson/go-download (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/jimmidyson/go-download (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/kvm/domain.go:28:2: cannot find package "github.com/libvirt/libvirt-go" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/libvirt/libvirt-go (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/libvirt/libvirt-go (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/console/console.go:28:2: cannot find package "github.com/mattn/go-isatty" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/mattn/go-isatty (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/mattn/go-isatty (from $GOPATH)
go/src/k8s.io/minikube/pkg/drivers/kvm/domain.go:29:2: cannot find package "github.com/pkg/errors" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/pkg/errors (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/pkg/errors (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/config/config.go:28:2: cannot find package "github.com/spf13/viper" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/github.com/spf13/viper (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/github.com/spf13/viper (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/translate/translate.go:26:2: cannot find package "golang.org/x/text/language" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/golang.org/x/text/language (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/golang.org/x/text/language (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/console/console.go:29:2: cannot find package "golang.org/x/text/message" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/golang.org/x/text/message (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/golang.org/x/text/message (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/console/style.go:23:2: cannot find package "golang.org/x/text/number" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/golang.org/x/text/number (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/golang.org/x/text/number (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:25:2: cannot find package "k8s.io/api/apps/v1" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/api/apps/v1 (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/api/apps/v1 (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:26:2: cannot find package "k8s.io/api/core/v1" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/api/core/v1 (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/api/core/v1 (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:27:2: cannot find package "k8s.io/apimachinery/pkg/api/errors" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/api/errors (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/api/errors (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:28:2: cannot find package "k8s.io/apimachinery/pkg/apis/meta/v1" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/apis/meta/v1 (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/apis/meta/v1 (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:29:2: cannot find package "k8s.io/apimachinery/pkg/fields" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/fields (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/fields (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:30:2: cannot find package "k8s.io/apimachinery/pkg/labels" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/labels (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/labels (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubeconfig.go:31:2: cannot find package "k8s.io/apimachinery/pkg/runtime" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/runtime (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/runtime (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:32:2: cannot find package "k8s.io/apimachinery/pkg/runtime/schema" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/runtime/schema (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/runtime/schema (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/config.go:27:2: cannot find package "k8s.io/apimachinery/pkg/util/net" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/util/net (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/util/net (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:33:2: cannot find package "k8s.io/apimachinery/pkg/util/wait" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/util/wait (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/util/wait (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:34:2: cannot find package "k8s.io/apimachinery/pkg/watch" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/apimachinery/pkg/watch (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/apimachinery/pkg/watch (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:35:2: cannot find package "k8s.io/client-go/kubernetes" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/client-go/kubernetes (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/client-go/kubernetes (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/proxy/proxy.go:28:2: cannot find package "k8s.io/client-go/rest" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/client-go/rest (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/client-go/rest (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:36:2: cannot find package "k8s.io/client-go/tools/cache" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/client-go/tools/cache (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/client-go/tools/cache (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/constants/constants.go:29:2: cannot find package "k8s.io/client-go/tools/clientcmd" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/client-go/tools/clientcmd (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/client-go/tools/clientcmd (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubeconfig.go:32:2: cannot find package "k8s.io/client-go/tools/clientcmd/api" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/client-go/tools/clientcmd/api (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/client-go/tools/clientcmd/api (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubeconfig.go:33:2: cannot find package "k8s.io/client-go/tools/clientcmd/api/latest" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/client-go/tools/clientcmd/api/latest (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/client-go/tools/clientcmd/api/latest (from $GOPATH)
go/src/k8s.io/minikube/pkg/minikube/constants/constants.go:30:2: cannot find package "k8s.io/client-go/util/homedir" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/client-go/util/homedir (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/client-go/util/homedir (from $GOPATH)
go/src/k8s.io/minikube/pkg/util/kubernetes.go:38:2: cannot find package "k8s.io/kubernetes/cmd/kubeadm/app/constants" in any of:
        /nix/store/q6b1ywhnvmrfd84azzqnrb4mchkihsvb-go-1.12.7/share/go/src/k8s.io/kubernetes/cmd/kubeadm/app/constants (from $GOROOT)
        /tmp/nix-build-docker-machine-kvm2-1.2.0.drv-0/go/src/k8s.io/kubernetes/cmd/kubeadm/app/constants (from $GOPATH)
builder for '/nix/store/y4q382a7y8v0xv4prc2kwd4bwd7ib6pv-docker-machine-kvm2-1.2.0.drv' failed with exit code 1
error: build of '/nix/store/y4q382a7y8v0xv4prc2kwd4bwd7ib6pv-docker-machine-kvm2-1.2.0.drv' failed
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.8, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(matt): `"nixpkgs-19.09pre190104.9fd5b752e13"`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: docker-machine-kvm2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69499
