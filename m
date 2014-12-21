From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Powertop doesn't work out of the box
Date: Sun, 21 Dec 2014 22:48:16 +0000
Message-ID: <5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5424
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Powertop doesn't work on my new Thinkpad T440s:

```
  unknown op '{'
  Model-specific registers (MSR) 
  not found (try enabling CONFIG_X86_MSR).
  read_msr cpu0 0xe8 : No such file or directory
```

I had to load the _msr_ kernel module (`modprobe msr`) first to fix powertop. Now it works without issues. I don't know what to do. Is this a bug? Should _msr_ loaded on all systems? or just thinkpads? or maybe just in the case of using powertop?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5424
