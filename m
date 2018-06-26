From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.3 -> 1.4
Date: Tue, 26 Jun 2018 13:44:35 +0000
Message-ID: <42572.c400313893@nixpkgs.nixlore.dev>
In-Reply-To: <42572@nixpkgs.nixlore.dev>
References: <42572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42572#issuecomment-400313893
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good! Here's what I'm seeing:

```
(gdb) bt
#0  0x00007f04b0ae8be0 in raise () from /nix/store/83lrbvbmxrgv7iz49mgd42yvhi473xp6-glibc-2.27/lib/libc.so.6
#1  0x00007f04b0ae9dc1 in abort () from /nix/store/83lrbvbmxrgv7iz49mgd42yvhi473xp6-glibc-2.27/lib/libc.so.6
#2  0x00007f04b0b2a2ac in __libc_message () from /nix/store/83lrbvbmxrgv7iz49mgd42yvhi473xp6-glibc-2.27/lib/libc.so.6
#3  0x00007f04b0b3049a in malloc_printerr () from /nix/store/83lrbvbmxrgv7iz49mgd42yvhi473xp6-glibc-2.27/lib/libc.so.6
#4  0x00007f04b0b3110c in _int_free () from /nix/store/83lrbvbmxrgv7iz49mgd42yvhi473xp6-glibc-2.27/lib/libc.so.6
#5  0x00007f04c02df670 in r_core_config_init () from /nix/store/2wdfqblcmvh2r1rh31z6fp2bdqhvi68m-radare2-2.6.0/lib/libr_core.so.2.6.0
#6  0x00007f04c034ef3b in r_core_init () from /nix/store/2wdfqblcmvh2r1rh31z6fp2bdqhvi68m-radare2-2.6.0/lib/libr_core.so.2.6.0
#7  0x00007f04c034f180 in r_core_new () from /nix/store/2wdfqblcmvh2r1rh31z6fp2bdqhvi68m-radare2-2.6.0/lib/libr_core.so.2.6.0
#8  0x0000000000443f7a in ?? ()
#9  0x00000000004440b1 in ?? ()
#10 0x00000000004795ab in ?? ()
#11 0x0000000000500c12 in ?? ()
#12 0x000000000043ce3f in ?? ()
#13 0x00007f04b0ad5b8e in __libc_start_main () from /nix/store/83lrbvbmxrgv7iz49mgd42yvhi473xp6-glibc-2.27/lib/libc.so.6
#14 0x000000000043e91a in ?? ()
(gdb) 
```

.... Whoa!

I'm seeing same crash simply running radare2 (2.6.0) from latest-- the r2 in my profile earlier (2.5.0, not sure where from) doesn't have this issue.

Maybe it doesn't like my config or something? Will investigate, glad it works for you, sounds like problem with (or at least specific to) my setup!
