From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: uses packages from wrong kernel?
Date: Mon, 19 Feb 2018 00:29:23 +0000
Message-ID: <35157.c366562917@nixpkgs.nixlore.dev>
In-Reply-To: <35157@nixpkgs.nixlore.dev>
References: <35157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35157#issuecomment-366562917
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, curiously my current system has it twice but both are using the wrong kernel:

```console
$ ls -l /run/current-system/kernel
lrwxrwxrwx 19 root root 64 Dec 31  1969 /run/current-system/kernel -> /nix/store/qz7iar4i59blg6y3ad7sm0c6lqkld4cz-linux-4.15.3/bzImage
$ nix-store -q --tree /run/current-system/sw|grep nvidia-x11
|   +---/nix/store/7dhhfxnyp3qxvfwls2snf82qh9wx06f2-nvidia-x11-390.25
|   |   +---/nix/store/7dhhfxnyp3qxvfwls2snf82qh9wx06f2-nvidia-x11-390.25 [...]
|   +---/nix/store/h5ly780pmj762x2rffsxcxxbiwwdrs5h-nvidia-x11-390.25-4.9.81
|   |   +---/nix/store/h5ly780pmj762x2rffsxcxxbiwwdrs5h-nvidia-x11-390.25-4.9.81 [...]
|   +---/nix/store/nwiza6j870jsxw3yapy47z2c35bwkr79-nvidia-x11-390.25-4.9.81-bin
|   |   +---/nix/store/h5ly780pmj762x2rffsxcxxbiwwdrs5h-nvidia-x11-390.25-4.9.81 [...]
|   +---/nix/store/7dhhfxnyp3qxvfwls2snf82qh9wx06f2-nvidia-x11-390.25 [...]
|   +---/nix/store/rb13q0v25l8cxcx2yb44hi5kckn540sn-nvidia-x11-390.25
|   |   +---/nix/store/rb13q0v25l8cxcx2yb44hi5kckn540sn-nvidia-x11-390.25 [...]
```
