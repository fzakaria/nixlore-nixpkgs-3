From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flannel service: fix enable expression
Date: Sun, 22 Jan 2017 21:01:11 +0000
Message-ID: <22038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22038
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to surround the equality check in parentheses, otherwise the expression is interpreted as

```
services.etcd.enable = (mkDefault cfg.etcd.endpoints) == ["http://127.0.0.1:2379"];
```

which gets very confused.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22038
base-commit: 15b4a3702714043c0f5d4b273bd1cbbde2dccf72
