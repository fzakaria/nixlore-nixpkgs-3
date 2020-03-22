From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weechat declarative scripts cannot be reloaded
Date: Sun, 22 Mar 2020 12:40:35 +0000
Message-ID: <83137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83137
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Scripts specified declaratively with `weechat.override` are not reloaded on `/python reload` (or `/perl reload`, etc).

**To Reproduce**
Steps to reproduce the behavior:
1. build
```nix
let pkgs =  import <nixpkgs> {}; in
pkgs.weechat.override {
  configure = { availablePlugins, ... }: {
    scripts = with pkgs.weechatScripts; [
      wee-slack
    ];
  };
}
```
2. run `result/bin/weechat`
3. `/python list`correctly lists `slack`
4. `/python reload` outputs:
`python: unloading script "slack"`
but nothing about reloading it
5. `/python list` says no python script is loaded

**Expected behavior**
5. `python list` mentions slack

**Metadata**
reproduced on 1ff9d94

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: weechat
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83137
