From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken package: salt
Date: Fri, 23 Dec 2016 06:25:55 +0000
Message-ID: <20458.c268946187@nixpkgs.nixlore.dev>
In-Reply-To: <20458@nixpkgs.nixlore.dev>
References: <20458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20458#issuecomment-268946187
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is helpful, the backtrace reads
```
#0  0x00007f57dd4e58d8 in ?? ()
#1  0x000000000000106d in ?? ()
#2  0x00007ffd0c526c50 in ?? ()
#3  0x00007ffd0c526c58 in ?? ()
#4  0x00007ffd0c526c68 in ?? ()
#5  0x00007ffd0c526cb0 in ?? ()
#6  0x0000000000000000 in ?? ()
```

I tried running the underlying `.salt-wrapped` under `pdb` from my system installation, and it worked fine. Something must be wrong with the environment, or a component in `salt`'s closure, and I'm not sure how to proceed.

I have tried `nix-env --upgrade --eq salt` and still the issue persists.
Here's an strace, if that helps.
[strace-salt.log.txt](https://github.com/NixOS/nixpkgs/files/670345/strace-salt.log.txt)
The last few lines are
```
open("/nix/store/7560325dmw3vkj7mfg7bcw9zb9hfqgfh-openssl-1.0.2j/lib/libcrypto.so", O_RDONLY|O_CLOEXEC) = 15
read(15, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0y\6\0\0\0\0\0"..., 832) = 832
fstat(15, {st_mode=S_IFREG|0555, st_size=2589440, ...}) = 0
close(15)                               = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0xb0} ---
+++ killed by SIGSEGV (core dumped) +++
```

I assumed it was a bad python interpreter and tried running the python interpreter from that closure. It worked fine.
