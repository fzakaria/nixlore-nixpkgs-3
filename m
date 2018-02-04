From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 4.15 breakage tracking
Date: Sun, 04 Feb 2018 14:51:34 +0000
Message-ID: <34459.c362912140@nixpkgs.nixlore.dev>
In-Reply-To: <34459@nixpkgs.nixlore.dev>
References: <34459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34459#issuecomment-362912140
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spl is broken, so anyone running ZFS is currently SOL:
```
/tmp/nix-build-spl-0.7.5-4.15.drv-0/source/module/spl/spl-taskq.c: In function 'taskq_dispatch':
/tmp/nix-build-spl-0.7.5-4.15.drv-0/source/module/spl/spl-taskq.c:593:16: error: 'struct timer_list' has no member named 'data'
  t->tqent_timer.data = 0;
                ^
/tmp/nix-build-spl-0.7.5-4.15.drv-0/source/module/spl/spl-taskq.c: In function 'taskq_dispatch_delay':
/tmp/nix-build-spl-0.7.5-4.15.drv-0/source/module/spl/spl-taskq.c:643:16: error: 'struct timer_list' has no member named 'data'
  t->tqent_timer.data = (unsigned long)t;
                ^
/tmp/nix-build-spl-0.7.5-4.15.drv-0/source/module/spl/spl-taskq.c:644:26: error: assignment from incompatible pointer type [-Werror=incompatible-pointer-types]
  t->tqent_timer.function = task_expire;
                          ^
/tmp/nix-build-spl-0.7.5-4.15.drv-0/source/module/spl/spl-taskq.c: In function 'taskq_init_ent':
/tmp/nix-build-spl-0.7.5-4.15.drv-0/source/module/spl/spl-taskq.c:735:2: error: implicit declaration of function 'init_timer' [-Werror=implicit-function-declaration]
  init_timer(&t->tqent_timer);
```
