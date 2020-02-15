From: "r-darwish" <r-darwish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go get breaks with "ld: framework not found CoreFoundation"
Date: Sat, 15 Feb 2020 14:42:43 +0000
Message-ID: <80177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80177
X-GitHub-Login: r-darwish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using macOS 10.15.3 for starting with go development. I installed Go 1.13.7 using nix and followed [these instructions](https://github.com/micro/micro#install). However, `go get` breaks with:

```
/nix/store/fws3qldkjn3mc183sa7ny1pk469z9w9a-go-1.13.7/share/go/pkg/tool/darwin_amd64/link: running /nix/store/2mf11yf4ggz39f1ryhwg528qfn9g5mbj-clang-wrapper-7.1.0/bin/cc failed: exit status 1
ld: framework not found CoreFoundation
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```

I've seen https://github.com/NixOS/nixpkgs/issues/9329 and https://github.com/NixOS/nixpkgs/issues/10263 but I'm not sure if they're relevant as they are old and closed.

Compilation worked when I used Go 1.13.8 from Homebrew


**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i go`
2. `export GO111MODULE=on`
3. `go get github.com/micro/micro/v2`

**Expected behavior**
Compilation should work

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.3.0, macOS 10.15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(roey): `"nixpkgs-20.03pre212770.cc1ae9f21b9"`
 - channels(root): `"nixpkgs-20.03pre212770.cc1ae9f21b9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80177
