From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Difficulties with `kubenetes-helm` on unstable branch
Date: Thu, 25 Oct 2018 21:06:02 +0000
Message-ID: <49120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49120
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I install `unstable.kubernetes-helm`, then I get version `2.11+unreleased`, which causes problems with Tiller image pulls.

Alternatively, if I try to pull a specific version like this:
```
…
      (unstablePkgs.kubernetes-helm.overrideAttrs (orig: {
        name = "kubernetes-helm-2.11.0";
        src = pkgs.fetchurl {
          url = "https://kubernetes-helm.storage.googleapis.com/helm-v2.11.0-linux-amd64.tar.gz";
          sha256 = "1fhjla7sdj9bcsl96lb2pi8pqa0jgibwz1kxcr0vsb6yjxv0nlfv";
        };
      }))
…
``` 

Then I get this build failure:

```
can't load package: package k8s.io/helm/cmd/helm: cannot find package "k8s.io/helm/cmd/helm" in any of:
        /nix/store/pfd7i56qpqmja2mrmm5yadgb36bhd57n-go-1.11/share/go/src/k8s.io/helm/cmd/helm (from $GOROOT)
        /tmp/nix-build-kubernetes-helm-2.11.0.drv-0/go/src/k8s.io/helm/cmd/helm (from $GOPATH)
can't load package: package k8s.io/helm/cmd/tiller: cannot find package "k8s.io/helm/cmd/tiller" in any of:
        /nix/store/pfd7i56qpqmja2mrmm5yadgb36bhd57n-go-1.11/share/go/src/k8s.io/helm/cmd/tiller (from $GOROOT)
        /tmp/nix-build-kubernetes-helm-2.11.0.drv-0/go/src/k8s.io/helm/cmd/tiller (from $GOPATH)
can't load package: package k8s.io/helm/cmd/rudder: cannot find package "k8s.io/helm/cmd/rudder" in any of:
        /nix/store/pfd7i56qpqmja2mrmm5yadgb36bhd57n-go-1.11/share/go/src/k8s.io/helm/cmd/rudder (from $GOROOT)
        /tmp/nix-build-kubernetes-helm-2.11.0.drv-0/go/src/k8s.io/helm/cmd/rudder (from $GOPATH)
builder for '/nix/store/j3y0x4z4hqndag41kakyyjq8slinxzcp-kubernetes-helm-2.11.0.drv' failed with exit code 1
cannot build derivation '/nix/store/dv9c436msy70yi4z8r5hgvl47x2j0qxb-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/74zy80h02lcjndjf5wjs7sn9zzrcgws4-nixos-system-pan-18.03.133311.5d19e3e78fb.drv': 1 dependencies couldn't be built
error: build of '/nix/store/74zy80h02lcjndjf5wjs7sn9zzrcgws4-nixos-system-pan-18.03.133311.5d19e3e78fb.drv' failed
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.03.133311.5d19e3e78fb (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(matt): `"nixos-18.03.133236.8edf566ee40, unstable-19.03pre152634.218ce4de508"`
 - channels(root): `"nixos-18.03, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49120
