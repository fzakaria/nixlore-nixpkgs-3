From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 08 Dec 2015 18:18:12 +0000
Message-ID: <1248.c162967427@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162967427
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I had to mention it before explicitly: the machine has no DNS registration (it is a virtual box guest).
(But neither had it before and emacs had no slowdowns at startup.)

`hostname` (without `-a`) works here too, both with and without

```
networking.extraHosts = "127.0.0.1 crystal";
```

added to `configuration.nix`:

```
$ time strace hostname
[... snip ...]
mprotect(0xb7753000, 8192, PROT_READ)   = 0
mprotect(0xb777c000, 4096, PROT_READ)   = 0
uname({sysname="Linux", nodename="crystal", ...}) = 0
fstat64(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 1), ...}) = 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb75b4000
write(1, "crystal\n", 8crystal
)                = 8
exit_group(0)                           = ?
+++ exited with 0 +++

real    0m0.006s
user    0m0.001s
sys 0m0.002s
```
