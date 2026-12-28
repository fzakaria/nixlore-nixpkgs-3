From: "wmorland" <wmorland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitstatus
Date: Mon, 28 Dec 2026 12:08:15 +0000
Message-ID: <608442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608442
X-GitHub-Login: wmorland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

 `nix build -L --no-link 'github:NixOS/nixpkgs/dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0#gitstatus.romkatv_libgit2'` on `aarch64-darwin`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358207106

### Relevant log output

```console
[ 27%] Building C object src/CMakeFiles/git2internal.dir/config.c.o
[ 28%] Building C object src/CMakeFiles/git2internal.dir/config_cache.c.o
[ 28%] Built target http-parser
[ 28%] Building C object src/CMakeFiles/git2internal.dir/config_entries.c.o
[ 29%] Building C object src/CMakeFiles/git2internal.dir/config_file.c.o
[ 29%] Building C object src/CMakeFiles/git2internal.dir/config_mem.c.o
/nix/var/nix/builds/nix-6832-1196038980/source/src/config_file.c:340:35: error: incompatible pointer types passing 'git_config_entries **' (aka 'struct git_config_entries **') to parameter of type 'void **' [-Wincompatible-pointer-types]
  340 |   __atomic_store(&entry->payload, &entries, __ATOMIC_RELAXED);
      |                                   ^~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/git2internal.dir/build.make:471: src/CMakeFiles/git2internal.dir/config_file.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:154: src/CMakeFiles/git2internal.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Additional context

last good Hydra build [2026-12-20](https://hydra.nixos.org/build/357992854), first failure [2026-12-24](https://hydra.nixos.org/build/358207106); Linux builds still succeed; `zsh-powerlevel10k` breaks as a result

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/pha443h90acp9ffp9qcgy62rn7irffjr-source`
```

### Notify maintainers

@mmlb @SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608442
