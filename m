From: "mythmon" <mythmon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sakura from unstable channel: SIGSEGV on start
Date: Wed, 06 Jul 2016 23:44:12 +0000
Message-ID: <16584.c230940415@nixpkgs.nixlore.dev>
In-Reply-To: <16584@nixpkgs.nixlore.dev>
References: <16584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16584#issuecomment-230940415
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue

```
>>> valgrind sakura
==4689== Memcheck, a memory error detector
==4689== Copyright (C) 2002-2015, and GNU GPL'd, by Julian Seward et al.
==4689== Using Valgrind-3.11.0 and LibVEX; rerun with -h for copyright info
==4689== Command: sakura
==4689== 

** (sakura:4689): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
==4689== Invalid read of size 2
==4689==    at 0x406B85: sakura_set_size (in /nix/store/2i4jcifn9sm8m1l4s5411b4linkfd73n-sakura-3.2.0/bin/sakura)
==4689==    by 0x40D7A7: sakura_add_tab (in /nix/store/2i4jcifn9sm8m1l4s5411b4linkfd73n-sakura-3.2.0/bin/sakura)
==4689==    by 0x4068F9: main (in /nix/store/2i4jcifn9sm8m1l4s5411b4linkfd73n-sakura-3.2.0/bin/sakura)
==4689==  Address 0x2 is not stack'd, malloc'd or (recently) free'd
==4689== 
==4689== 
==4689== Process terminating with default action of signal 11 (SIGSEGV)
==4689==  Access not within mapped region at address 0x2
==4689==    at 0x406B85: sakura_set_size (in /nix/store/2i4jcifn9sm8m1l4s5411b4linkfd73n-sakura-3.2.0/bin/sakura)
==4689==    by 0x40D7A7: sakura_add_tab (in /nix/store/2i4jcifn9sm8m1l4s5411b4linkfd73n-sakura-3.2.0/bin/sakura)
==4689==    by 0x4068F9: main (in /nix/store/2i4jcifn9sm8m1l4s5411b4linkfd73n-sakura-3.2.0/bin/sakura)
==4689==  If you believe this happened as a result of a stack
==4689==  overflow in your program's main thread (unlikely but
==4689==  possible), you can try to increase the size of the
==4689==  main thread stack using the --main-stacksize= flag.
==4689==  The main thread stack size used in this run was 8388608.
==4689== 
==4689== HEAP SUMMARY:
==4689==     in use at exit: 1,982,436 bytes in 19,501 blocks
==4689==   total heap usage: 166,651 allocs, 147,150 frees, 10,160,189 bytes allocated
==4689== 
==4689== LEAK SUMMARY:
==4689==    definitely lost: 160 bytes in 3 blocks
==4689==    indirectly lost: 661 bytes in 8 blocks
==4689==      possibly lost: 4,940 bytes in 71 blocks
==4689==    still reachable: 1,792,339 bytes in 18,217 blocks
==4689==                       of which reachable via heuristic:
==4689==                         length64           : 4,328 bytes in 68 blocks
==4689==                         newarray           : 1,968 bytes in 43 blocks
==4689==         suppressed: 0 bytes in 0 blocks
==4689== Rerun with --leak-check=full to see details of leaked memory
==4689== 
==4689== For counts of detected and suppressed errors, rerun with: -v
==4689== ERROR SUMMARY: 1 errors from 1 contexts (suppressed: 1 from 1)
```
