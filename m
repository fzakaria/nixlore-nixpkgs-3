From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkg highlight: fix conf_dir
Date: Thu, 18 Jun 2015 14:10:20 +0000
Message-ID: <8385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8385
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes an issue locating the default configuration directory:
``` console
$ strace highlight </dev/null 2>&1 | fgrep etc/highlight
stat("/nix/store/vksc49amxai7jzdmc1mdr90926jp81zk-highlight-3.18/etc/highlightfiletypes.conf", 0x7ffd4c801df0) = -1 ENOENT (No such file or directory)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8385
base-commit: 43a8793555f6d55777f3c3b30ba9367bf1a7f285
