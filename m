From: "rain-1" <rain-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: GS plugin failed to open
Date: Tue, 15 Jan 2019 19:33:39 +0000
Message-ID: <40834.c454521374@nixpkgs.nixlore.dev>
In-Reply-To: <40834@nixpkgs.nixlore.dev>
References: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834#issuecomment-454521374
X-GitHub-Login: rain-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka Thank you for pointing me to that comment. I have tried it out now but it did not affect this problem, I got the same error.

I had a look in strace and I saw this (my username is nix)
```
[pid  3615] write(5, "\tBinding   GS: /home/nix/.nix-pr"..., 66 <unfinished ...>
[pid  3634] <... mprotect resumed> )    = 0
[pid  3615] <... write resumed> )       = 66
[pid  3615] stat64("/home/nix/.nix-profile/lib/pcsx2/libGSdx-1.0.0.so",  <unfinished ...>
[pid  3634] mprotect(0xf0d96000, 4096, PROT_READ|PROT_WRITE <unfinished ...>
[pid  3615] <... stat64 resumed> {st_mode=S_IFREG|0555, st_size=1375880, ...}) = 0
[pid  3634] <... mprotect resumed> )    = 0
[pid  3615] openat(AT_FDCWD, "/home/nix/.nix-profile/lib/pcsx2/libGSdx-1.0.0.so", O_RDONLY|O_CLOEXEC) = 11
[pid  3615] read(11, "\177ELF\1\1\1\3\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0`\224\0\0004\0\0\0"..., 512) = 512
[pid  3615] fstat64(11, {st_mode=S_IFREG|0555, st_size=1375880, ...}) = 0
[pid  3634] mprotect(0xf0d97000, 4096, PROT_READ|PROT_WRITE <unfinished ...>
[pid  3615] mmap2(NULL, 7143048, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 11, 0 <unfinished ...>
```
but I am not sure how to interpret it. The file exists and is readable (despite being owned by root)
