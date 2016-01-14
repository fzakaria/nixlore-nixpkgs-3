From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atd batch command broken
Date: Thu, 14 Jan 2016 20:54:11 +0000
Message-ID: <12392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12392
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my configuration.nix I have enabled atd:
`services.atd.enable = true;`
The rebuild works without any errors, "at" works, but using "batch" as a normal user fails. Here is an example:
```
$ at 21:48 
warning: commands will be executed using /bin/sh
at> touch test.123
at> <EOT>
job 2 at Thu Jan 14 21:48:00 2016
$ date
Do 14. Jan 21:47:46 CET 2016
$ ls -l test.123
-rw-r--r-- 1 abcdef users 0 14. Jan 21:48 test.123
$ rm test.123 
$ batch
warning: commands will be executed using /bin/sh
Cannot open lockfile /var/spool/atjobs/.SEQ: Permission denied
$ ls -l /var/spool/
insgesamt 0
drwxrwx--T 1 atd atd 8 14. Jan 21:48 atjobs
drwxrwx--T 1 atd atd 0 14. Jan 21:48 atspool
$ ls -l $(which at)
-r-s--s--x 1 atd atd 12576 14. Jan 21:46 /var/setuid-wrappers/at
$ ls -l $(which batch)
-r-s--s--x 1 atd atd 12576 14. Jan 21:46 /var/setuid-wrappers/batch
$ ls -l /etc/at/
insgesamt 4
-rw-r----- 1 root atd  0 14. Jan 21:42 at.deny
$ nixos-version 
15.09.911.53286a8 (Dingo)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12392
