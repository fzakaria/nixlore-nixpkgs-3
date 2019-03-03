From: "CapSel" <CapSel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install elasticsearch plugins
Date: Sun, 03 Mar 2019 11:09:34 +0000
Message-ID: <56777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56777
X-GitHub-Login: CapSel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There is an error in install stage when configuring plugins for elastic search. It is present in 18.09 channel and on master branch of nixpkgs.

### Steps to reproduce
1. Put in /etc/nixos/configuration.nix
```
    services.elasticsearch = {
      package = pkgs.elasticsearch-oss;
      enable = true;
      listenAddress = "127.0.0.1";
      plugins = with pkgs.elasticsearchPlugins; [ search_guard ];
    };
```

2. run `nixos-rebuild switch --upgrade` and watch the error

```
# nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/1japx4r2c62bg73lcliqym2cdv6rs1jy-elastic-search-guard-6.5.1-23.2.drv
  /nix/store/h6ix04i05f4phq1iw5pgfv85pqz2flp4-elasticsearch-plugins.drv
  /nix/store/06fappd5hvca2pnwacp44c79dmiqnq02-unit-script-elasticsearch-pre-start.drv
  /nix/store/n21q7p1bd0c4d06rgqc92c0zpnx5xyjl-unit-elasticsearch.service.drv
  /nix/store/5yqg22vjg8kab686lqh89975pmvnc4bg-system-units.drv
  /nix/store/0dfi2vk99dqnrsnj5rdw2s982c1fzmz7-etc.drv
  /nix/store/svljia18z1s7g4dkiyr83ydlkvcjg11j-nixos-system-bonsai-18.09.2292.4c0be408155.drv
building '/nix/store/1japx4r2c62bg73lcliqym2cdv6rs1jy-elastic-search-guard-6.5.1-23.2.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Error: Could not find or load main class org.elasticsearch.tools.java_version_checker.JavaVersionChecker
builder for '/nix/store/1japx4r2c62bg73lcliqym2cdv6rs1jy-elastic-search-guard-6.5.1-23.2.drv' failed with exit code 1
cannot build derivation '/nix/store/h6ix04i05f4phq1iw5pgfv85pqz2flp4-elasticsearch-plugins.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/06fappd5hvca2pnwacp44c79dmiqnq02-unit-script-elasticsearch-pre-start.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n21q7p1bd0c4d06rgqc92c0zpnx5xyjl-unit-elasticsearch.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5yqg22vjg8kab686lqh89975pmvnc4bg-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0dfi2vk99dqnrsnj5rdw2s982c1fzmz7-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/svljia18z1s7g4dkiyr83ydlkvcjg11j-nixos-system-bonsai-18.09.2292.4c0be408155.drv': 1 dependencies couldn't be built
error: build of '/nix/store/svljia18z1s7g4dkiyr83ydlkvcjg11j-nixos-system-bonsai-18.09.2292.4c0be408155.drv' failed
```

3. Or from master:

```
[root@bonsai:~/nixpkgs]# git pull --rebase
Already up to date.
Current branch master is up to date.

[root@bonsai:~/nixpkgs]# git status
On branch master
Your branch is up to date with 'origin/master'.

nothing to commit, working tree clean

[root@bonsai:~/nixpkgs]# nix-build /root/nixpkgs/ -A pkgs.elasticsearchPlugins.search_guard
these derivations will be built:
  /nix/store/vis8n7i9b9w8pxd5wzqvdmzsf3b2by9d-elastic-search-guard-6.5.1-23.2.drv
building '/nix/store/vis8n7i9b9w8pxd5wzqvdmzsf3b2by9d-elastic-search-guard-6.5.1-23.2.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Error: Could not find or load main class org.elasticsearch.tools.java_version_checker.JavaVersionChecker
builder for '/nix/store/vis8n7i9b9w8pxd5wzqvdmzsf3b2by9d-elastic-search-guard-6.5.1-23.2.drv' failed with exit code 1
error: build of '/nix/store/vis8n7i9b9w8pxd5wzqvdmzsf3b2by9d-elastic-search-guard-6.5.1-23.2.drv' failed
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
[root@bonsai:~]# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev
copying path '/nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
error: restoring parent mount namespace: Invalid argument

[root@bonsai:~]# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 18.09.2292.4c0be408155 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.2292.4c0be408155, nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56777
