From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Allow users to specify their own SSH moduli file
Date: Tue, 20 Jan 2015 14:52:13 +0000
Message-ID: <5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5870
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ in the wake of https://stribika.github.io/2015/01/04/secure-secure-shell.html ]

Keep only higher than 2048 bits length prime numbers used for the Diffie-Hellman Group Exchange key exchange method
### Before
```
[root@mail:~]# awk '$5 > 2000' /etc/ssh/moduli |wc -l
176
[root@mail:~]# awk '$5 < 2000' /etc/ssh/moduli |wc -l
86
[root@mail:~]# wc -l /etc/ssh/moduli
262 /etc/ssh/moduli
```
### After
```
[root@mail:~/nixpkgs]# git cherry-pick d2fa06c37a4f1945ae7408c2d6a78fc658d32685
[root@mail:~/nixpkgs]# nixos-rebuild switch -I nixpkgs=/root/nixpkgs

[root@mail:~]# awk '$5 > 2000' /etc/ssh/moduli |wc -l
176
[root@mail:~]# awk '$5 < 2000' /etc/ssh/moduli |wc -l
0
[root@mail:~]# wc -l /etc/ssh/moduli
176 /etc/ssh/moduli
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5870
base-commit: 98556ef15023fa1a22ce14e066030713b411af67
