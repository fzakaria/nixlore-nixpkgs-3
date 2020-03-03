From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitaly/Gitlab does not build on unstable
Date: Tue, 03 Mar 2020 17:09:06 +0000
Message-ID: <81636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81636
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Gitaly does not build on nixos-unstable.

**To Reproduce**
Steps to reproduce the behavior:
1. check out nixpkgs rev 42f0be81ae05a8fe6d6e8e7f1c28652e7746e046
2. nix-build -A gitaly

**Expected behavior**
It should build fine.

**Screenshots**
```
builder for '/nix/store/172y7s5f2pxxwp01pgls4366fdb75jn4-gitaly-1.83.0.drv' failed with exit code 1; last 10 log lines:
  gitlab.com/gitlab-org/gitaly/internal/bootstrap/starter
  gitlab.com/gitlab-org/gitaly/cmd/gitaly
  gitlab.com/gitlab-org/gitaly/cmd/gitaly-debug
  gopkg.in/yaml.v2
  gitlab.com/gitlab-org/gitaly/cmd/gitaly-hooks
  github.com/libgit2/git2go
  # github.com/libgit2/git2go
  go/src/github.com/libgit2/git2go/git_dynamic.go:10:3: error: #error "Invalid libgit2 version; this git2go supports libgit2 v0.27"
     10 | # error "Invalid libgit2 version; this git2go supports libgit2 v0.27"
        |   ^~~~~
cannot build derivation '/nix/store/73yj3c5kkxazb4y38a671w2bhi1vkns8-gitlab-pre-start.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0jbb4hrmzv24ib9f2ryy2j0a74x266rh-unit-gitaly.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w4piskj4n2sbw573n7mjg314z1rgxxhl-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7jp2v6zfkyzrhbj8mlm88ygh9vcbgb6v-etc.drv': 1 dependencies couldn't be built
```

**Additional context**
#72544 might be responsible.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.7, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/var/src/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- gitaly
# a list of nixos modules affected by the problem
module:
- gitlab
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81636
