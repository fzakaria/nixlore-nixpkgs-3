From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lkrg: install module through modules_install
Date: Sun, 20 Dec 2026 02:02:20 +0000
Message-ID: <604881.c7878681855@nixpkgs.nixlore.dev>
In-Reply-To: <604881@nixpkgs.nixlore.dev>
References: <604881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604881#issuecomment-7878681855
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604881`
Commit: `a989aca0004410da63d02ec62b05a7bb3c8107aa`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- linuxPackages_latest.lkrg (linuxKernel.packages.linux_7_3.lkrg)

  ✅ 4 packages built:

- linuxKernel.packages.linux_6_1.lkrg
- linuxKernel.packages.linux_6_6.lkrg
- linuxPackages.lkrg (linuxKernel.packages.linux_6_18.lkrg)
- linuxKernel.packages.linux_6_12.lkrg

---

linuxPackages_latest.lkrg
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
make[4]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/scripts/Makefile.build:290: src/modules/exploit_detection/p_exploit_detection.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:2230: .] Error 2
make[2]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/build&#x27;
make: *** [Makefile:109: all] Error 2</pre>
