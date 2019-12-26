From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: forced change permissions
Date: Thu, 26 Dec 2019 12:11:12 +0000
Message-ID: <76174.c569048233@nixpkgs.nixlore.dev>
In-Reply-To: <76174@nixpkgs.nixlore.dev>
References: <76174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76174#issuecomment-569048233
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: just noticed a glob mention. :doh:

@flokli I'm testing `z` (small-z) and it doesn't change ownership. But big-Z does change ownership:

With 
```
    systemd.tmpfiles.rules = [
      "z '${config.services.nginx.stateDir}/logs' 0750 nginx nginx - -"
    ];
```
```
[root@s1:~]# chown root:root /var/spool/nginx/logs/somefile 

[root@s1:~]# ls -la /var/spool/nginx/logs
total 16
drwxr-x--- 2 nginx nginx 4096 Dec 26 12:00 .
drwxr-x--- 8 nginx nginx 4096 Dec 26 12:00 ..
-rw-r--r-- 1 nginx nginx   88 Dec 26 12:05 access.log
-rw-r--r-- 1 nginx nginx  380 Dec 26 12:00 error.log
-rw-r--r-- 1 root  root     0 Dec 26 12:00 somefile

[root@s1:~]# nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for root...
setting up tmpfiles

[root@s1:~]# ls -la /var/spool/nginx/logs
total 16
drwxr-x--- 2 nginx nginx 4096 Dec 26 12:00 .
drwxr-x--- 8 nginx nginx 4096 Dec 26 12:00 ..
-rw-r--r-- 1 nginx nginx   88 Dec 26 12:05 access.log
-rw-r--r-- 1 nginx nginx  380 Dec 26 12:00 error.log
-rw-r--r-- 1 root  root     0 Dec 26 12:00 somefile
```

With
```
    systemd.tmpfiles.rules = [
      "Z '${config.services.nginx.stateDir}/logs' 0750 nginx nginx - -"
    ];
```
```
[root@s1:~]# chown root:root /var/spool/nginx/logs/somefile 

[root@s1:~]# ls -la /var/spool/nginx/logs
total 16
drwxr-x--- 2 nginx nginx 4096 Dec 26 12:00 .
drwxr-x--- 8 nginx nginx 4096 Dec 26 12:00 ..
-rwxr-x--- 1 nginx nginx   88 Dec 26 12:05 access.log
-rwxr-x--- 1 nginx nginx  380 Dec 26 12:00 error.log
-rwxr-x--- 1 root  root     0 Dec 26 12:00 somefile

[root@s1:~]# nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for root...
setting up tmpfiles

[root@s1:~]# ls -la /var/spool/nginx/logs
total 16
drwxr-x--- 2 nginx nginx 4096 Dec 26 12:00 .
drwxr-x--- 8 nginx nginx 4096 Dec 26 12:00 ..
-rwxr-x--- 1 nginx nginx   88 Dec 26 12:05 access.log
-rwxr-x--- 1 nginx nginx  380 Dec 26 12:00 error.log
-rwxr-x--- 1 nginx nginx    0 Dec 26 12:00 somefile
```
