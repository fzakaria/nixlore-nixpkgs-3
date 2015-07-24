From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container: wrong message for --show-trace
Date: Fri, 24 Jul 2015 02:29:28 +0000
Message-ID: <8970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8970
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ sudo nixos-container create test --config "services.postgresql.enable = true;"
[sudo] password for danbst: 
host IP is 10.233.1.1, container IP is 10.233.1.2
error: The option `services.postgresql.package' is used but not defined.
(use ‘--show-trace’ to show detailed location information)
/run/current-system/sw/bin/nixos-container: failed to build initial container configuration

$ sudo nixos-container create test --config "services.postgresql.enable = true;" --show-trace
Unknown option: show-trace

$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8970
