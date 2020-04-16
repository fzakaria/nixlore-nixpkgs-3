From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.18.0 -> 1.18.1
Date: Thu, 16 Apr 2020 19:41:44 +0000
Message-ID: <85354.r394944652@nixpkgs.nixlore.dev>
In-Reply-To: <85354@nixpkgs.nixlore.dev>
References: <85354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85354#pullrequestreview-394944652
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After a couple of attempts (happy test race conditions), the tests passed on my machine :)
```
$ nix-build -I nixpkgs=. nixos/release.nix -A tests.kubernetes.rbac.singlenode -A tests.kubernetes.rbac.multinode -A tests.kubernetes.dns.singlenode -A tests.kubernetes.dns.multinode

/nix/store/irjyjsm6kmf8js31xwwnh1gyizkvh7pv-vm-test-run-kubernetes-rbac-singlenode
/nix/store/a3fdj1bf38mxmah1m7kmnnyrdw0ikzk6-vm-test-run-kubernetes-rbac-multinode
/nix/store/vq25yc76n4w15w13xfzm06z560k25nlz-vm-test-run-kubernetes-dns-singlenode
/nix/store/3f9dk0nkwd5gyl08v12vj0gickp0rixr-vm-test-run-kubernetes-dns-multinode
```

LGTM too. Thanks!

Reviewed-by: johanot <johanot@users.noreply.github.com>
