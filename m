From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building error with fish and bumblebee
Date: Thu, 28 Mar 2019 11:50:13 +0000
Message-ID: <58240.c477562939@nixpkgs.nixlore.dev>
In-Reply-To: <58240@nixpkgs.nixlore.dev>
References: <58240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58240#issuecomment-477562939
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil `/nix/store/p89bkk0p8hgwg6xfrw4x3pbf2nmw3la2-primus-lib-2015-04-28.drv` This thing depends on `/nix/store/vqq275dnd5lbjfdxffa8864w4mxrinx2-bash-4.4-p23/bin/bash`, while the latter is not executable. It is a `32-bit` program.
```
/nix/store/vqq275dnd5lbjfdxffa8864w4mxrinx2-bash-4.4-p23/bin/bash: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/sjsvwd9sqxjflmslnf8xs48aqpkb2sjy-glibc-2.27/lib/ld-linux.so.2, for GNU/Linux 2.6.32, not stripped
```
This default bash is `64-bit`
```
/nix/store/mcyvp1s45scjkkhyb1m16aqlsb8wr6hs-bash-interactive-4.4-p23/bin/bash: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```
