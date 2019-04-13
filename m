From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafx2: 2.4 -> 2.6
Date: Sat, 13 Apr 2019 16:09:10 +0000
Message-ID: <57739.c482828879@nixpkgs.nixlore.dev>
In-Reply-To: <57739@nixpkgs.nixlore.dev>
References: <57739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57739#issuecomment-482828879
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm this builds for me on non-nixos linux x86_64 but `grafx2` segfaults for me just after it spawns a window:

```
#0  0x00007ffff79505e7 in __memcpy_ssse3 () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
#1  0x0000000000418b9c in GFX2_UpdateRect ()
#2  0x0000000000418f97 in Flush_update ()
#3  0x00000000004769eb in Get_input ()
#4  0x000000000044b176 in Window_clicked_button ()
#5  0x000000000046c740 in Verbose_message ()
#6  0x0000000000407705 in Init_program ()
#7  0x0000000000407f96 in main ()
```
