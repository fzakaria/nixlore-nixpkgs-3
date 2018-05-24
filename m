From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate fails to start unless QT_QPA_PLATFORM_PLUGIN_PATH is set
Date: Thu, 24 May 2018 15:35:58 +0000
Message-ID: <41026.c391759850@nixpkgs.nixlore.dev>
In-Reply-To: <41026@nixpkgs.nixlore.dev>
References: <41026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41026#issuecomment-391759850
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works here without:

```
peter@dolores:~ $ echo $QT_QPA_PLATFORM_PLUGIN_PATH

peter@dolores:~ $ file $(which kate)
/run/current-system/sw/bin/kate: symbolic link to /nix/store/pm35jrp2nagsj0cw88svj8k9pn94jmi4-kate-18.04.1/bin/kate
peter@dolores:~ $ file /nix/store/pm35jrp2nagsj0cw88svj8k9pn94jmi4-kate-18.04.1/bin/kate                                                                                                                    ~
/nix/store/pm35jrp2nagsj0cw88svj8k9pn94jmi4-kate-18.04.1/bin/kate: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

And kate then launches as normal.
