From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pro-office-calculator: init at 1.0.6
Date: Sat, 08 Dec 2018 09:48:23 +0000
Message-ID: <51677.c445446755@nixpkgs.nixlore.dev>
In-Reply-To: <51677@nixpkgs.nixlore.dev>
References: <51677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51677#issuecomment-445446755
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running it (on x86_64-linux) I get an illegal instruction:
```
Program received signal SIGILL, Illegal instruction.
0x00007ffff5b2f1c5 in ?? () from /nix/store/x3jacyl2lp46wcd6n9qyn07rhafnsp1q-gcc-7.3.0-lib/lib/libstdc++.so.6
(gdb) where
#0  0x00007ffff5b2f1c5 in ?? () from /nix/store/x3jacyl2lp46wcd6n9qyn07rhafnsp1q-gcc-7.3.0-lib/lib/libstdc++.so.6
#1  0x00007ffff5b2f332 in std::random_device::_M_getval() () from /nix/store/x3jacyl2lp46wcd6n9qyn07rhafnsp1q-gcc-7.3.0-lib/lib/libstdc++.so.6
#2  0x0000000000514c10 in randomSeed() ()
#3  0x00000000004219d6 in _GLOBAL__sub_I_game_logic.cpp ()
#4  0x00000000005427ad in __libc_csu_init ()
#5  0x00007ffff4f11b1d in __libc_start_main () from /nix/store/mrfcv8ipiksfdrx3xq7dvcrzgg2jdfsw-glibc-2.27/lib/libc.so.6
#6  0x0000000000423eaa in _start ()
```
