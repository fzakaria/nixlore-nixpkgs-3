From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.atd.enable -> "batch" reports "Permission denied"
Date: Thu, 08 Dec 2016 21:28:35 +0000
Message-ID: <21005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21005
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The 'batch' program from the 'atd' service doesn't work. (The 'at' command works though.)

### Steps to reproduce
1. services.atd.enable = true.
2. Add yourself to 'atd' group.
3. Logout/login.
4. echo date | batch -> "[...] Cannot open lockfile /var/spool/atjobs/.SEQ: Permission denied"

```
$ ls -la /var/spool/atjobs/.SEQ
-rw------- 1 atd atd 6 des.   8 22:21 /var/spool/atjobs/.SEQ
```

### More
I wondered whether it could be that 'batch' wasn't setuid, but that's not the case:

```
$ ls -l /var/setuid-wrappers/at
-r-s--s--x 1 atd atd 12856 des.   8 22:11 /var/setuid-wrappers/at
$ ls -l /var/setuid-wrappers/batch
-r-s--s--x 1 atd atd 12856 des.   8 22:11 /var/setuid-wrappers/batch
```


## Technical details
* System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21005
