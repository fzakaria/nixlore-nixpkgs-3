From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterbridge, modules/matterbridge: init at 1.1.0
Date: Mon, 18 Sep 2017 20:22:10 +0000
Message-ID: <28892.c330344570@nixpkgs.nixlore.dev>
In-Reply-To: <28892@nixpkgs.nixlore.dev>
References: <28892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28892#issuecomment-330344570
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej It looks like it is some issue with the file meta data being different:

```
ryantm@nixos-dev ~/p/nixpkgs$ ls -lah /nix/store/*v1.1.0*
-r--r--r-- 1 root    root   2.3K Dec 31  1969 /nix/store/an68r6n3x7wpdygszdmkp1ic76fpx3bn-v1.1.0.tar.gz.drv
-r--r--r-- 1 root    root   2.3K Dec 31  1969 /nix/store/f78n0ivgzbps4hwl41h4ri7fvcns0bcn-v1.1.0.tar.gz.drv
-r--r--r-- 1 root    root   4.8M Dec 31  1969 /nix/store/h7h6mkh11945a7j0xypmw106fya6h39q-v1.1.0.tar.gz
-rw-r--r-- 1 nixbld1 nixbld 4.8M Sep  1 16:03 /nix/store/xc2w0fz8wmpgsa5b8qf6zsmli7pshd0l-v1.1.0.tar.gz
-rw------- 1 root    root      0 Sep  1 16:03 /nix/store/xc2w0fz8wmpgsa5b8qf6zsmli7pshd0l-v1.1.0.tar.gz.lock
ryantm@nixos-dev ~/p/nixpkgs$ sha256sum /nix/store/h7h6mkh11945a7j0xypmw106fya6h39q-v1.1.0.tar.gz
73ec9fed6cbb93b3aa34b54b179604103d36ab69dcdcafd09cb749cf9348c35a  /nix/store/h7h6mkh11945a7j0xypmw106fya6h39q-v1.1.0.tar.gz
ryantm@nixos-dev ~/p/nixpkgs$ sha256sum  /nix/store/xc2w0fz8wmpgsa5b8qf6zsmli7pshd0l-v1.1.0.tar.gz
73ec9fed6cbb93b3aa34b54b179604103d36ab69dcdcafd09cb749cf9348c35a  /nix/store/xc2w0fz8wmpgsa5b8qf6zsmli7pshd0l-v1.1.0.tar.gz
```
I'll make a PR to fix the matterbridge.

Ryan
