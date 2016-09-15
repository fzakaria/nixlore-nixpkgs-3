From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Kernel_warning_about_zswap_during_boot_after_16.03_?= =?utf-8?q?=E2=86=92_16.09?=
Date: Thu, 15 Sep 2016 02:36:50 +0000
Message-ID: <18533.c247217249@nixpkgs.nixlore.dev>
In-Reply-To: <18533@nixpkgs.nixlore.dev>
References: <18533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18533#issuecomment-247217249
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I am not sure where I need to add the `zbud` module. Whatever I do, the error persists.
However, if you change from `zbud` to `zsmalloc`, the error goes away.

```
boot.kernelParams = [ "zswap.zpool=zsmalloc" ];
```

From what I can tell, `zbud` is preferred over `zsmalloc`, so it may be worth the effort to make this work. I am not much of a kernel guy, so not quite sure where to start :)
