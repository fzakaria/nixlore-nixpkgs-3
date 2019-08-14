From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit fails behind proxy
Date: Wed, 14 Aug 2019 10:05:35 +0000
Message-ID: <66614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66614
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In my work environment, internet connectivity is through proxy. Trying to build ghcjs-base fails due to git fetch error.

~~~
$ nix-shell -p haskellPackages.ghcjs-base
...
exporting git://github.com/ghcjs/ghcjs-base (rev 01014ade3f8f5ae677df192d7c2a208bd795b96c) into /nix/store/rw6wianl67igvdka1jrddbsrq3q2kri8-ghcjs-base-01014ad
Initialized empty Git repository in /nix/store/rw6wianl67igvdka1jrddbsrq3q2kri8-ghcjs-base-01014ad/.git/
fatal: unable to look up github.com (port 9418) (Name or service not known)
fatal: unable to look up github.com (port 9418) (Name or service not known)
Unable to checkout 01014ade3f8f5ae677df192d7c2a208bd795b96c from git://github.com/ghcjs/ghcjs-base.
...
~~~

**To Reproduce**

Run below command behind a proxy.

~~~
$ nix-shell -p haskellPackages.ghcjs-base
~~~

**Expected behavior**

fetchGit operation must succeed.

**Additional context**

I ran into this when trying to build https://github.com/dmjio/miso

**Metadata**

~~~
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-55-generic, Ubuntu, 16.04.6 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(a0393778): `"nixpkgs-19.03.173266.bd1358fed9d, nixos-16.09-16.09.1763.51d4de9"`
 - nixpkgs: `/home/a0393778/.nix-defexpr/channels/nixpkgs`
~~~

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66614
