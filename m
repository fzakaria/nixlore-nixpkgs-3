From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundler: hash mismatch of source
Date: Fri, 13 Feb 2015 10:17:34 +0000
Message-ID: <6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6326
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When activating the gitlab service and rebuilding:

```
    services.gitlab = { 
      enable = true;
      databasePassword = "removed-for-issue-report";
    }; 
```

```
[zed@nixos-workstation:~]$ sudo nix-channel --update
[zed@nixos-workstation:~]$ sudo nixos-rebuild switch --upgrade --verbose
```

Fails with:

```
trying https://rubygems.org/downloads/mysql2-0.3.16.gem
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   154  100   154    0     0    131      0  0:00:01  0:00:01 --:--:--   131Receiving objects:  77% (84150/109285), 16.73 MiB | 494.00 KiB/s   
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0scanning for references inside ‘/nix/store/p65pkq14sdjb6vq7clpwyv3qqj7x9718-bundler-a2343c9’
output path ‘/nix/store/p65pkq14sdjb6vq7clpwyv3qqj7x9718-bundler-a2343c9’ should have r:sha256 hash ‘1l4r55n1wzr817l225l6pm97li1mxg9icd8s51cpfihh91nkdz68’, instead has ‘0l9ghs6xg0pv3ssik807jcvai3f0w83cskx7ymq6kr8f1h8lqbp0’
building path(s) ‘/nix/store/34n6wbchzi8fvskxarsj8wd979j902zk-mysql2-pre-install’
cannot build derivation ‘/nix/store/l248881kizq0wm296syb0g0ck0rpfppg-ruby-2.1.3-p0-bundler-HEAD.drv’: 1 dependencies couldn't be built
```
## System specs

```
[zed@nixos-workstation:~]$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
[zed@nixos-workstation:~]$ uname -a
Linux nixos-workstation 3.14.29 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
```
## Misc

For convenience here is the link to the latest commit to ruby-bundler: https://github.com/NixOS/nixpkgs/commit/7d8b2f0d60caea47b26692c94f86af70cec5bd20#diff-7cde46455d84d468d1a1b9c57fc96287

I does not seem like that commit introduced the problem. The hash was changed from `1f0isjrn4rwak3q6sbs6v6gqhwln32gv2dbd98r902nkg9i7y5i0` to `1l4r55n1wzr817l225l6pm97li1mxg9icd8s51cpfihh91nkdz68`, but the actual output on my machine was `0l9ghs6xg0pv3ssik807jcvai3f0w83cskx7ymq6kr8f1h8lqbp0`.

cc @cstrahan 

I can provide more information on request. I'm still pretty new to NixOS so I'm not sure what kind of information is relevant for creating issues.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6326
