From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated in over a month
Date: Sun, 05 Apr 2015 10:06:21 +0000
Message-ID: <7083.c89748544@nixpkgs.nixlore.dev>
In-Reply-To: <7083@nixpkgs.nixlore.dev>
References: <7083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7083#issuecomment-89748544
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current tests failures show two problems:
- simple installer test is failing, but I'm unable to reproduce locally
- all installer tests are failing on 32bit linux and I'm able to reproduce.

Running `nix-build nixos/tests/installer.nix -A swraid --option extra-binary-caches http://hydra.nixos.org --argstr system i686-linux` should give you:

```
machine# error checking the existence of http://tarballs.nixos.org/sha256/13029baw9kkyjgr7q3jccw2mz38amq7mmpr5p3bh775qawd1bisz:
machine# curl: (6) Couldn't resolve host 'tarballs.nixos.org'
machine# 
machine# trying http://xmlsoft.org/sources/libxslt-1.1.28.tar.gz
machine# Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
machine# Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
machine# Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
machine# curl: (6) Couldn't resolve host 'xmlsoft.org'
machine# error: cannot download libxslt-1.1.28.tar.gz from any mirror
```
