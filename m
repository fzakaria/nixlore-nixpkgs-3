From: "bddap" <bddap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expired source urls for xen hypervisor.
Date: Mon, 23 Oct 2017 23:33:07 +0000
Message-ID: <30745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30745
X-GitHub-Login: bddap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`bits.xensource.com` is no longer operational so the following expressions will break:

https://github.com/NixOS/nixpkgs/blob/9dfc2900271e38fda67c9bc24b03620a93ec1e96/pkgs/applications/virtualization/xen/4.8.nix#L40
https://github.com/NixOS/nixpkgs/blob/9dfc2900271e38fda67c9bc24b03620a93ec1e96/pkgs/applications/virtualization/xen/4.5.nix#L40

### Steps to reproduce

```
curl http://bits.xensource.com/oss-xen/release/4.5.5/xen-4.5.5.tar.gz > /dev/null
```

## Technical details

* System: 17.09.1789.8fefa85f5c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1789.8fefa85f5c
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30745
