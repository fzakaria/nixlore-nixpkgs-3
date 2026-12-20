From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lkrg: install module through modules_install
Date: Sun, 20 Dec 2026 02:38:25 +0000
Message-ID: <604881.c7879134219@nixpkgs.nixlore.dev>
In-Reply-To: <604881@nixpkgs.nixlore.dev>
References: <604881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604881#issuecomment-7879134219
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604881`
Commit: `a989aca0004410da63d02ec62b05a7bb3c8107aa`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- linuxPackages_latest.lkrg (linuxKernel.packages.linux_7_3.lkrg)
- linuxPackages_xanmod_latest.lkrg (linuxKernel.packages.linux_xanmod_latest.lkrg, linuxPackages_xanmod_stable.lkrg)
- linuxPackages_zen.lkrg (linuxKernel.packages.linux_zen.lkrg)

  ✅ 5 packages built:

- linuxKernel.packages.linux_6_1.lkrg
- linuxKernel.packages.linux_6_12.lkrg
- linuxPackages.lkrg (linuxKernel.packages.linux_6_18.lkrg)
- linuxKernel.packages.linux_6_6.lkrg
- linuxPackages_xanmod.lkrg (linuxKernel.packages.linux_xanmod.lkrg)

---

Error logs: `x86_64-linux`

linuxPackages_latest.lkrg
<pre>      |             ^~~~~~~~~~~
src/modules/exploit_detection/p_exploit_detection.c: In function &#x27;p_update_ed_process&#x27;:
src/modules/exploit_detection/p_exploit_detection.c:452:4: error: implicit declaration of function &#x27;strncpy&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  452 |    strncpy(p_source-&gt;p_ed_task.p_comm, p_task-&gt;comm, TASK_COMM_LEN);
      |    ^~~~~~~
src/modules/exploit_detection/p_exploit_detection.c:19:1: note: include &#x27;&lt;string.h&gt;&#x27; or provide a declaration of &#x27;strncpy&#x27;
   18 | #include &quot;../../p_lkrg_main.h&quot;
  +++ |+#include &lt;string.h&gt;
   19 |
src/modules/exploit_detection/p_exploit_detection.c:452:4: warning: incompatible implicit declaration of built-in function &#x27;strncpy&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch8;;]
  452 |    strncpy(p_source-&gt;p_ed_task.p_comm, p_task-&gt;comm, TASK_COMM_LEN);
      |    ^~~~~~~
src/modules/exploit_detection/p_exploit_detection.c:452:4: note: include &#x27;&lt;string.h&gt;&#x27; or provide a declaration of &#x27;strncpy&#x27;
make[4]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/scripts/Makefile.build:290: src/modules/exploit_detection/p_exploit_detection.o] Error 1
make[3]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:2230: .] Error 2
make[2]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/build&#x27;
make: *** [Makefile:109: all] Error 2</pre>

linuxPackages_xanmod_latest.lkrg
<pre>src/modules/exploit_detection/p_exploit_detection.c: In function &#x27;p_update_ed_process&#x27;:
src/modules/exploit_detection/p_exploit_detection.c:452:4: error: implicit declaration of function &#x27;strncpy&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  452 |    strncpy(p_source-&gt;p_ed_task.p_comm, p_task-&gt;comm, TASK_COMM_LEN);
      |    ^~~~~~~
src/modules/exploit_detection/p_exploit_detection.c:19:1: note: include &#x27;&lt;string.h&gt;&#x27; or provide a declaration of &#x27;strncpy&#x27;
   18 | #include &quot;../../p_lkrg_main.h&quot;
  +++ |+#include &lt;string.h&gt;
   19 |
src/modules/exploit_detection/p_exploit_detection.c:452:4: warning: incompatible implicit declaration of built-in function &#x27;strncpy&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch8;;]
  452 |    strncpy(p_source-&gt;p_ed_task.p_comm, p_task-&gt;comm, TASK_COMM_LEN);
      |    ^~~~~~~
src/modules/exploit_detection/p_exploit_detection.c:452:4: note: include &#x27;&lt;string.h&gt;&#x27; or provide a declaration of &#x27;strncpy&#x27;
make[4]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/scripts/Makefile.build:290: src/modules/exploit_detection/p_exploit_detection.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:2243: .] Error 2
make[2]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/build&#x27;
make: *** [Makefile:109: all] Error 2</pre>

linuxPackages_zen.lkrg
<pre>src/modules/exploit_detection/syscalls/pCFI/p_mark_inode_dirty/../../../../../modules/print_log/p_lkrg_print_log.h:138:21: note: in expansion of macro &#x27;printk&#x27;
  138 |       p_print_ret = printk(KERN_DEBUG   P_LKRG_SIGNATURE &quot;FLOOD: &quot; p_fmt &quot;\n&quot;, ## p_args); \
      |                     ^~~~~~
/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/include/linux/kern_levels.h:15:25: note: in expansion of macro &#x27;KERN_SOH&#x27;
   15 | #define KERN_DEBUG      KERN_SOH &quot;7&quot;    /* debug-level messages */
      |                         ^~~~~~~~
src/modules/exploit_detection/syscalls/pCFI/p_mark_inode_dirty/../../../../../modules/print_log/p_lkrg_print_log.h:138:28: note: in expansion of macro &#x27;KERN_DEBUG&#x27;
  138 |       p_print_ret = printk(KERN_DEBUG   P_LKRG_SIGNATURE &quot;FLOOD: &quot; p_fmt &quot;\n&quot;, ## p_args); \
      |                            ^~~~~~~~~~
src/modules/exploit_detection/syscalls/pCFI/p_mark_inode_dirty/p_mark_inode_dirty.c:35:13: note: in expansion of macro &#x27;p_print_log&#x27;
   35 |             p_print_log(P_LOG_ALERT, &quot;BLOCK: Task: Changing inode %lu&#x27;s mode from 0%o to 0 and uid/gid to 65534&quot;,
      |             ^~~~~~~~~~~
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: src/modules/exploit_detection/p_exploit_detection.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/build&#x27;
make: *** [Makefile:109: all] Error 2</pre>
