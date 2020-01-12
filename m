From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions
Date: Sun, 12 Jan 2020 12:42:17 +0000
Message-ID: <73165.c573411510@nixpkgs.nixlore.dev>
In-Reply-To: <73165@nixpkgs.nixlore.dev>
References: <73165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73165#issuecomment-573411510
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably want to chown /home/sirc/.factorio/ to your user and group

@worldofpeace That is what is weird to me because `ls -laR .factorio` sends back

Output of the command
```
.factorio:
total 788
drwxr-xr-x  4 sirc users   4096 23 déc.  22:39 .
drwx------ 46 sirc users   4096 27 déc.  10:12 ..
-rw-r--r--  1 sirc users     19 23 déc.  22:39 achievements.dat
-rw-r--r--  1 sirc users   8777 15 déc.  15:56 blueprint-storage-demo.dat
-rwxr-xr-x  1 sirc users  23038 23 déc.  22:30 config.cfg
-rw-r--r--  1 sirc users 727369 23 déc.  22:30 crop-cache.dat
-rw-r--r--  1 sirc users   4144 23 déc.  22:39 factorio-current.log
-rw-r--r--  1 sirc users   4148 23 déc.  22:27 factorio-previous.log
drwxr-xr-x  2 sirc users   4096 23 déc.  22:39 mods
-rw-r--r--  1 sirc users    959 23 déc.  22:39 player-data.json
drwxr-xr-x  2 sirc users   4096 15 déc.  15:55 saves

.factorio/mods:
total 12
drwxr-xr-x 2 sirc users 4096 23 déc.  22:39 .
drwxr-xr-x 4 sirc users 4096 23 déc.  22:39 ..
-rw-r--r-- 1 sirc users   85 23 déc.  22:39 mod-list.json

.factorio/saves:
total 8
drwxr-xr-x 2 sirc users 4096 15 déc.  15:55 .
drwxr-xr-x 4 sirc users 4096 23 déc.  22:39 ..
```
which states that all the files are already in my group's and in my user's permissions and are read and writable.
