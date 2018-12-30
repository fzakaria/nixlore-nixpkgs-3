From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test: set machines fqdn in /etc/hosts
Date: Sun, 30 Dec 2018 18:43:59 +0000
Message-ID: <51661.c450579202@nixpkgs.nixlore.dev>
In-Reply-To: <51661@nixpkgs.nixlore.dev>
References: <51661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51661#issuecomment-450579202
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kubernetes tests seems to be broken for me, but I guess that has nothing to do with this PR

```
$ nix-build nixos/release.nix -A tests.kubernetes.dns
error: anonymous function at /home/infinisil/src/nixpkgs/nixos/default.nix:1:1 called with unexpected argument 'config', at /home/infinisil/src/nixpkgs/nixos/tests/kubernetes/base.nix:3:10
```

Ah this got fixed in https://github.com/NixOS/nixpkgs/pull/51938
