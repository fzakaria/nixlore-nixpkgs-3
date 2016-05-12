From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go static compilation is broken
Date: Thu, 12 May 2016 01:14:42 +0000
Message-ID: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just recently updated to the latest nixos-unstable commit.

`go build --ldflags '-extldflags "-static"' .` was working before.

Now it results in:

```
time go build --ldflags '-extldflags "-static"' .                                                                                                                     18:10:02
# k8s.io/kubernetes/cmd/hyperkube
/nix/store/wz2nx10xv5m6hn5j91w15abxnlz7sjsp-go-1.6.2/share/go/pkg/tool/linux_amd64/link: running gcc failed: exit status 1
/nix/store/s0kpgl8a101lkymj599f5a04s4wflf5s-binutils-2.26-dev/bin/ld: cannot find -lpthread
/nix/store/s0kpgl8a101lkymj599f5a04s4wflf5s-binutils-2.26-dev/bin/ld: cannot find -lc
collect2: error: ld returned 1 exit status

go build --ldflags '-extldflags "-static"' .  289.63s user 19.02s system 525% cpu 58.706 total
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15399
