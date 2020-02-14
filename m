From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: minor fixes
Date: Fri, 14 Feb 2020 15:26:41 +0000
Message-ID: <79736.c586335692@nixpkgs.nixlore.dev>
In-Reply-To: <79736@nixpkgs.nixlore.dev>
References: <79736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79736#issuecomment-586335692
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[danbst@station:~/dev/nixpkgs]$ sudo ./result/bin/nixos-container --nixos-path nixos create test1 --config '{ services.nginx.enable = true; }'
host IP is 10.233.2.1, container IP is 10.233.2.2
error: syntax error, unexpected '{', at /var/lib/containers/test1/etc/nixos/configuration.nix:8:3
(use '--show-trace' to show detailed location information)
./result/bin/nixos-container: failed to build initial container configuration

[danbst@station:~/dev/nixpkgs]$ cat /var/lib/containers/test1/etc/nixos/configuration.nix
cat: /var/lib/containers/test1/etc/nixos/configuration.nix: No such file or directory
```
Maybe it is possible to leave configuration file, so inspection of a problem is easier?
