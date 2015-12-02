From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA kernel/userspace interface issue due to cuda.so.1
Date: Wed, 02 Dec 2015 17:30:36 +0000
Message-ID: <11390.c161373130@nixpkgs.nixlore.dev>
In-Reply-To: <11390@nixpkgs.nixlore.dev>
References: <11390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11390#issuecomment-161373130
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, nix can't control the kernel ABI. A pragmatic way to manage the userspace/kernel version is to pin the linuxPackages, kernel headers, and kernel driver versions in nixpkgs to what the host system provides. 

So, in `top-level/all_packages.nix`, have

```
  linuxPackages = linuxPackages_CentOS6;
```

Where `linuxPackages_CentOS6` is what the host system is running. 

Likewise the nvidia driver version would need to be pinned. 

It might even be possible to do kernel ABI auto-detection.. ?
