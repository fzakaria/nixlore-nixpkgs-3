From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apt: 1.4.6 -> 1.8.4
Date: Thu, 26 Sep 2019 20:14:23 +0000
Message-ID: <69571.c535668547@nixpkgs.nixlore.dev>
In-Reply-To: <69571@nixpkgs.nixlore.dev>
References: <69571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69571#issuecomment-535668547
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce your segfaults on nixos, debian, or archlinux. Do you get them with the old version as well?

```
[root@hydra:~/nixpkgs]# NIX_PATH=nixpkgs=$(pwd) nix-shell --pure -p apt --command "apt --version"
apt 1.8.4 (amd64)
E: Unable to determine a suitable packaging system type
```

```
[root@hydra:~/nixpkgs]# NIX_PATH=nixpkgs=$(pwd) nix-shell --pure -p apt --command "apt"
E: Unable to determine a suitable packaging system type
```

```
[root@hydra:~/nixpkgs]# NIX_PATH=nixpkgs=$(pwd) nix-shell --pure -p apt --command "apt-config"
E: Unable to determine a suitable packaging system type
```
