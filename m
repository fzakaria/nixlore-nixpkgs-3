From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.10
Date: Sun, 20 May 2018 08:13:21 +0000
Message-ID: <38445.c390465173@nixpkgs.nixlore.dev>
In-Reply-To: <38445@nixpkgs.nixlore.dev>
References: <38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38445#issuecomment-390465173
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azazel75 it's part of the nixos test expressions, which I wasn't familiar with at that point.
Within the nixpkgs repository, you can run it as follows:
```
nix-build nixos/tests/kubernetes -A dns.singlenode
```

I can't reproduce my above result at the moment, instead I'm getting this error:

```
error: anonymous function at /home/steveej/src/github/NixOS/nixpkgs/pkgs/build-support/docker/default.nix:38:5 called without required argument 'imageDigest', at /home/steveej/src/github/NixOS/nixpkgs/nixos/modules/services/cluster/kubernetes/dashboard.nix:11:11
(use '--show-trace' to show detailed location information)
```
