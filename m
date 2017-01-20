From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Fri, 20 Jan 2017 22:12:50 +0000
Message-ID: <21955.c274193917@nixpkgs.nixlore.dev>
In-Reply-To: <21955@nixpkgs.nixlore.dev>
References: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955#issuecomment-274193917
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrapped all of the executables with your libredirect patch, and managed to get a *different* error message — maybe that's progress!

```
ld.so: object '/nix/store/vcq8sdpzs3arhsh6i6a7wkqn8gnms231-libredirect-0/lib/libredirect.so'
from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored."
```

I guess this is because some of them are 32-bit binaries:

```
result/bin/.c3pldrv-wrapped:                  ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/562mkrhl9pw9ynd5pps5vgkjxdpgjvxx-glibc-2.24/lib/ld-linux.so.2, for GNU/Linux 2.2.5, stripped
result/bin/.cnpkbidi-wrapped:                 ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/562mkrhl9pw9ynd5pps5vgkjxdpgjvxx-glibc-2.24/lib/ld-linux.so.2, for GNU/Linux 2.2.5, stripped
result/bin/.cnpkmoduleufr2-wrapped:           ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/562mkrhl9pw9ynd5pps5vgkjxdpgjvxx-glibc-2.24/lib/ld-linux.so.2, for GNU/Linux 2.2.5, stripped
result/lib/cups/backend/.cnusb-wrapped:       ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
result/lib/cups/filter/.pstoufr2cpca-wrapped: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/q3wx1gab2ysnk5nyvyyg56ana2v4r2ar-glibc-2.24/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

`pstoufr2cpca` (64-bit) is the name that popped up in the log, but maybe `cnpkbidi` (32-bit) is what's actually failing. I guess the `./preload.c` is there to patch the 32-bit binaries.

It has a `dlopen` function, but it patches `/usr/lib` only, not `/usr/share`. Will attack that next.
