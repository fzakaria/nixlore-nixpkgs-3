From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [package request] browsh
Date: Tue, 10 Jul 2018 14:35:06 +0000
Message-ID: <43283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43283
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[browsh](https://github.com/browsh-org/browsh) isn't yet available in Nixpkgs, which is a bummer since I wanted to check it out :).

## Technical details

We'll probably need to go the "source" route (preferable anyway) since the "static binary" immediately starts looking for a dynamic linker/loader, here's a quick strace:

```strace
26577 09:29:20 execve("./browsh_1.2.3_linux_amd64", ["./browsh_1.2.3_linux_amd64"], 0x7ffde0240890 /* 70 vars */) = 0
26577 09:29:20 mmap(0xa41000, 6477494, PROT_READ|PROT_WRITE|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, 0, 0) = 0xa41000
26577 09:29:20 readlink("/proc/self/exe", "/home/will/nixpkgs/tmp/browsh/br"..., 4096) = 54
26577 09:29:20 mmap(0x400000, 6557696, PROT_NONE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x400000
26577 09:29:20 mmap(0x400000, 3021456, PROT_READ|PROT_WRITE|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x400000
26577 09:29:20 mprotect(0x400000, 3021456, PROT_READ|PROT_EXEC) = 0
26577 09:29:20 mmap(0x6e2000, 2423142, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0x2e2000) = 0x6e2000
26577 09:29:20 mprotect(0x6e2000, 2423142, PROT_READ) = 0
26577 09:29:20 mmap(0x932000, 963264, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0x532000) = 0x932000
26577 09:29:20 mprotect(0x932000, 963264, PROT_READ|PROT_WRITE) = 0
26577 09:29:20 mmap(0xa1e000, 139352, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0xa1e000
26577 09:29:20 open("/lib64/ld-linux-x86-64.so.2", O_RDONLY) = -1 ENOENT (No such file or directory)
26577 09:29:20 exit(127)                = ?
26577 09:29:20 +++ exited with 127 +++
```

Suggesting it's an unpacker of dynamically linked executables or something? Haven't investigated beyond the above :).  Source looks like it's someone else's cup-of-tea :3.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43283
