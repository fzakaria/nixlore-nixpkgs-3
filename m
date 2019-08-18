From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Sun, 18 Aug 2019 11:40:42 +0000
Message-ID: <66496.c522314240@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-522314240
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some simplifications:

- changed from `callPackage` to `callPackages`, which allows overriding attributes per package
- expose only minor versions, not patch versions in `all-packages`
- remove `mkKubernetes`, as i do not see major benefit having that method exposed (you can use `overrideDerivation` to change source for particular version).
- updated `version.json` with new kubernetes 1.15 and change default version to the latest one
- simplified `mkversion.sh` script and replace `/usr/bin/env` shebang with `nix-shell`

This is how you can build different versions of kubernetes and override different things, like go version:

- Override go version

```
nix-build -E 'with import ./. { }; kubernetes_1_15.override { go = go_1_12; }'
```

- Override source

```
# What i'm doing here is stupid, but you get an idea
nix-build -E 'with import ./. { }; kubernetes.overrideDerivation (p: { src = kubernetes_1_14.src;
})'
```

- Change components

```
nix-build -E 'with import ./. { }; kubernetes_1_4.override { components = ["cmd/kubectl" "cmd/kubeadm"]; }'
```
