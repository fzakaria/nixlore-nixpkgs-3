From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: 1.4.2 -> 1.5.0
Date: Mon, 20 Apr 2020 09:55:37 +0000
Message-ID: <85298.c616440917@nixpkgs.nixlore.dev>
In-Reply-To: <85298@nixpkgs.nixlore.dev>
References: <85298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85298#issuecomment-616440917
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I  get:
```
nix-review pr 85298
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/85298/head:refs/nixpkgs-review/1
remote: Enumerating objects: 15, done.
remote: Counting objects: 100% (15/15), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 20 (delta 11), reused 12 (delta 11), pack-reused 5
Unpacking objects: 100% (20/20), 4.11 KiB | 280.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   7dc2439a1be..2f0ee4bd0bc  master               -> refs/nixpkgs-review/0
 + 983ded604fe...5d38dc7f1bd refs/pull/85298/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/bart/.cache/nixpkgs-review/pr-85298-1/nixpkgs 2f0ee4bd0bc34e608540c7193a53af314c0cf1da
Preparing worktree (detached HEAD 2f0ee4bd0bc)
Updating files: 100% (21522/21522), done.
HEAD is now at 2f0ee4bd0bc Merge pull request #85371 from Mic92/tmpfiles
$ git merge --no-commit 5d38dc7f1bdcf150bdc9b6f464cb616b2efbfd30
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bart/.cache/nixpkgs-review/pr-85298-1/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: build of '/nix/store/vnfbfkpi66qp9067wlap4i0q36ng2y4v-python3.7-scipy-1.4.1.drv' on 'ssh://nxb-4' failed: builder for '/nix/store/vnfbfkpi66qp9067wlap4i0q36ng2y4v-python3.7-scipy-1.4.1.drv' failed with exit code 1
builder for '/nix/store/vnfbfkpi66qp9067wlap4i0q36ng2y4v-python3.7-scipy-1.4.1.drv' failed with exit code 1; last 10 log lines:
    File "setup.py", line 536, in setup_package
      setup(**metadata)
    File "/nix/store/qb19waw8994w0jm43rsxn43b244i8a0v-python3.7-numpy-1.18.1/lib/python3.7/site-packages/numpy/distutils/core.py", line 137, in setup
      config = configuration()
    File "setup.py", line 435, in configuration
      raise NotFoundError(msg)
  numpy.distutils.system_info.NotFoundError: No lapack/blas resources found.
  builder for '/nix/store/vnfbfkpi66qp9067wlap4i0q36ng2y4v-python3.7-scipy-1.4.1.drv' failed with exit code 1
  principal> process result: Terminated 199
  631: failed: NixPermanentFailure builder for '/nix/store/vnfbfkpi66qp9067wlap4i0q36ng2y4v-python3.7-scipy-1.4.1.drv' failed with exit code 1
cannot build derivation '/nix/store/n5ci05l1akj96qjaj1gj869shsl75wgd-python3.7-pybind11-2.4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4amvs3qn21frzh7qb5vyall3wxq2k8qn-python3.7-pikepdf-1.11.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qpxk5zxjy75cvjb81q55m3byj1g0i073-pdfarranger-1.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5w3grd9qm5qg3gsyb64gffmv2agjbr6n-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 274 copied (1467.7 MiB), 335.2 MiB DL]
error: build of '/nix/store/5w3grd9qm5qg3gsyb64gffmv2agjbr6n-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/85298
1 package failed to build:
pdfarranger

[0.0 MiB DL]
error: build log of '/nix/store/qpxk5zxjy75cvjb81q55m3byj1g0i073-pdfarranger-1.5.0.drv' is not available
$ nix-shell /home/bart/.cache/nixpkgs-review/pr-85298-1/shell.nix
these paths will be fetched (1.51 MiB download, 8.27 MiB unpacked):
  /nix/store/35hb71frwcrzsza8zqij7bfxq8q4bkng-bash-interactive-4.4-p23-dev
  /nix/store/3sm2b4pvvklsrsyrz8wcv3jjgar4d0g1-bash-interactive-4.4-p23-info
  /nix/store/5l0635ri9amhlfyzgp5py5266a04g1bc-readline-7.0p5
  /nix/store/ac30x2sxy076i00mj7qh2jlbk7dl73za-bash-interactive-4.4-p23
  /nix/store/fnb8nwx4g98rzinkq29k7hr574164ix9-bash-interactive-4.4-p23-doc
  /nix/store/fswcn4pqynfm14zccnrgq0dk7hprvxnr-bash-interactive-4.4-p23-man
copying path '/nix/store/fnb8nwx4g98rzinkq29k7hr574164ix9-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/3sm2b4pvvklsrsyrz8wcv3jjgar4d0g1-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/fswcn4pqynfm14zccnrgq0dk7hprvxnr-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/5l0635ri9amhlfyzgp5py5266a04g1bc-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/ac30x2sxy076i00mj7qh2jlbk7dl73za-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/35hb71frwcrzsza8zqij7bfxq8q4bkng-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
```
