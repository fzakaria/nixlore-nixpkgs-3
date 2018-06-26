From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.3 -> 1.4
Date: Tue, 26 Jun 2018 14:13:43 +0000
Message-ID: <42572.c400324156@nixpkgs.nixlore.dev>
In-Reply-To: <42572@nixpkgs.nixlore.dev>
References: <42572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42572#issuecomment-400324156
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

valgrind complains:

```
==31071== Invalid free() / delete / delete[] / realloc()
==31071==    at 0x4C2E278: free (in /nix/store/1i9jrscpis8gawy0iarm3k888wqy0331-valgrind-3.13.0/lib/valgrind/vgpreload_memcheck-amd64-linux.so)
==31071==    by 0x518666F: r_core_config_init (in /nix/store/mgww57p9i9jbgkhnp9s98k5ssjka0qsx-radare2-2.6.0/lib/libr_core.so.2.6.0)
==31071==    by 0x51F5F3A: r_core_init (in /nix/store/mgww57p9i9jbgkhnp9s98k5ssjka0qsx-radare2-2.6.0/lib/libr_core.so.2.6.0)
==31071==    by 0x4038E5: main (in /nix/store/mgww57p9i9jbgkhnp9s98k5ssjka0qsx-radare2-2.6.0/bin/radare2)
==31071==  Address 0x5248118 is in a r-x mapped file /nix/store/mgww57p9i9jbgkhnp9s98k5ssjka0qsx-radare2-2.6.0/lib/libr_core.so.2.6.0 segment
```

Which I'm saying because **wut**.

Hacking our expression to use latest radare2 from git fixes things, and hopefully indicates it's a bug they've since fixed in the 300+ commits made since 2.6.0 :).

Unfortunately Cutter 1.4 doesn't build against it, haha, but I'm good for now.  Thanks!
