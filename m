From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Tue, 22 Apr 2025 14:45:51 +0000
Message-ID: <69338.c2821578170@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-2821578170
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-shell -E '{pkgs ? import <nixpkgs> {} }: (pkgs.buildFHSUserEnv { name = "test"; targetPkgs = _: [];}).env'

FWIW you can use `sudo` *before* entering that shell, and then you'll be `root` within it. However, you still won't be able to run `sudo`. Not sure if it helps:
```shell
 yajo  sudo nix-shell -E '{pkgs ? import <nixpkgs> {} }: (pkgs.buildFHSUserEnv { name = "test"; targetPkgs = pkgs: (with pkgs; [ sudo ]);}).env'

[root@iceland:/home/yajo]# whoami
root

[root@iceland:/home/yajo]# sudo whoami
sudo: unable to initialize PAM: Error crítico: cancelación inmediata

[root@iceland:/home/yajo]# 
exit
```
