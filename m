From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System partly frozen
Date: Tue, 26 Nov 2019 14:05:02 +0000
Message-ID: <72984.c558643474@nixpkgs.nixlore.dev>
In-Reply-To: <72984@nixpkgs.nixlore.dev>
References: <72984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72984#issuecomment-558643474
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue again today.

I logged in from a locked state and clicked on a link in Dino (XMPP chat client) and a new tab in Chromium should have opened, but instead the system froze except the cursor. It might be related to the radeon driver.
```
Nov 26 14:43:30 ethmoid kernel: BUG: unable to handle kernel NULL pointer dereference at 0000000000000000
Nov 26 14:43:30 ethmoid kernel: PGD 0 P4D 0 
Nov 26 14:43:30 ethmoid kernel: Oops: 0000 [#1] SMP PTI
Nov 26 14:43:30 ethmoid kernel: CPU: 3 PID: 17207 Comm: X Tainted: G           O      4.19.81 #1-NixOS
Nov 26 14:43:30 ethmoid kernel: Hardware name: LENOVO 20J4000XGE/20J4000XGE, BIOS R0GET64W (1.64 ) 03/16/2018
Nov 26 14:43:30 ethmoid kernel: RIP: 0010:radeon_vm_fini+0x13c/0x240 [radeon]
Nov 26 14:43:30 ethmoid kernel: Code: 8d 7c 24 68 e8 a5 e4 dc ff 49 8b 44 24 68 48 8b 78 10 48 83 c7 70 c6 07 00 0f 1f 40 00 e9 19 ff ff ff 48 8b 45 48 4c 8d 6d 48 <48> 8b 08 4c 8d 60 a8 48 8d 59 a8 49 39 c5 74 30 49 8d 7c 24 70 e8
Nov 26 14:43:30 ethmoid kernel: RSP: 0018:ffffa91a080c7d48 EFLAGS: 00010246
Nov 26 14:43:30 ethmoid kernel: RAX: 0000000000000000 RBX: ffff9ae80b934000 RCX: 0000000000000000
Nov 26 14:43:30 ethmoid kernel: RDX: 0000000000000000 RSI: ffff9ae38ac0b600 RDI: ffff9ae38ac0b620
Nov 26 14:43:30 ethmoid kernel: RBP: ffff9ae38ac0b600 R08: 0000000000000001 R09: 0000000000000000
Nov 26 14:43:30 ethmoid kernel: R10: ffff9ae80ce43000 R11: 0000000000000000 R12: ffff9ae80b8bd000
Nov 26 14:43:30 ethmoid kernel: R13: ffff9ae38ac0b648 R14: ffff9ae80b934000 R15: ffff9ae807aeb868
Nov 26 14:43:30 ethmoid kernel: FS:  00007f0a0b6ad040(0000) GS:ffff9ae81f380000(0000) knlGS:0000000000000000
Nov 26 14:43:30 ethmoid kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Nov 26 14:43:30 ethmoid kernel: CR2: 0000000000000000 CR3: 000000048a00a004 CR4: 00000000003626e0
Nov 26 14:43:30 ethmoid kernel: Call Trace:
Nov 26 14:43:30 ethmoid kernel:  radeon_driver_postclose_kms+0x15c/0x1c0 [radeon]
Nov 26 14:43:30 ethmoid kernel:  drm_file_free.part.7+0x1f6/0x2c0 [drm]
Nov 26 14:43:30 ethmoid kernel:  drm_release+0x89/0xc0 [drm]
Nov 26 14:43:30 ethmoid kernel:  __fput+0xac/0x1e0
Nov 26 14:43:30 ethmoid kernel:  task_work_run+0x8a/0xb0
Nov 26 14:43:30 ethmoid kernel:  do_exit+0x2e3/0xb00
Nov 26 14:43:30 ethmoid kernel:  ? handle_mm_fault+0xd6/0x200
Nov 26 14:43:30 ethmoid kernel:  do_group_exit+0x3a/0xa0
Nov 26 14:43:30 ethmoid kernel:  __x64_sys_exit_group+0x14/0x20
Nov 26 14:43:30 ethmoid kernel:  do_syscall_64+0x4e/0x100
Nov 26 14:43:30 ethmoid kernel:  entry_SYSCALL_64_after_hwframe+0x44/0xa9
Nov 26 14:43:30 ethmoid kernel: RIP: 0033:0x7f0a0bc75676
Nov 26 14:43:30 ethmoid kernel: Code: Bad RIP value.
Nov 26 14:43:30 ethmoid kernel: RSP: 002b:00007ffe9ca21f18 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
Nov 26 14:43:30 ethmoid kernel: RAX: ffffffffffffffda RBX: 00007f0a0bd5f5a0 RCX: 00007f0a0bc75676
Nov 26 14:43:30 ethmoid kernel: RDX: 0000000000000000 RSI: 000000000000003c RDI: 0000000000000000
Nov 26 14:43:30 ethmoid kernel: RBP: 0000000000000000 R08: 00000000000000e7 R09: fffffffffffffd50
Nov 26 14:43:30 ethmoid kernel: R10: 00007f0a04017000 R11: 0000000000000246 R12: 00007f0a0bd5f5a0
Nov 26 14:43:30 ethmoid kernel: R13: 0000000000000670 R14: 00007f0a0bd68488 R15: 0000000000000000
```
Here is the full [todays_syslog.txt](https://github.com/NixOS/nixpkgs/files/3892147/todays_syslog.txt)

The time was frozen at 14:44 but the power buttom presses where still logged, so something was still working.

I will update the system and we can see then if it happens again.

---

Still NixOS 19.09.1019.c5aabb0d603

Chromium 78.0.3904.70
