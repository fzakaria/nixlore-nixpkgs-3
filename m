From: "riaqn" <riaqn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sakura from unstable channel: SIGSEGV on start
Date: Mon, 11 Jul 2016 14:38:41 +0000
Message-ID: <16584.c231754086@nixpkgs.nixlore.dev>
In-Reply-To: <16584@nixpkgs.nixlore.dev>
References: <16584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16584#issuecomment-231754086
X-GitHub-Login: riaqn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, gdb session:

```
Thread 1 "sakura" received signal SIGSEGV, Segmentation fault.
0x0000000000406b85 in sakura_set_size ()
(gdb) bt
#0  0x0000000000406b85 in sakura_set_size ()
#1  0x000000000040d7a8 in sakura_add_tab ()
#2  0x00000000004068fa in main ()
```

Before the crash, it prints

```
Gtk-Message: Failed to load module "canberra-gtk-module"
```

I don't know if it's related, though.
