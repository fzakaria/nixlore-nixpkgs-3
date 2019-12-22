From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sun, 22 Dec 2019 15:09:48 +0000
Message-ID: <56255.c568271264@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-568271264
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before update - 
```
sudo ls -lah /var/spool/nginx/logs
итого 20K
drwxr-x--- 2 nginx nginx 4,0K дек 22 15:53 .
drwxr-x--- 8 nginx nginx 4,0K дек 22 15:53 ..
-rw-r--r-- 1 root  root  1,4K дек 22 15:53 access.log
-rw-r--r-- 1 root  root   134 дек 22 15:53 error.log
-rw-r--r-- 1 root  root     5 дек 22 15:53 nginx.pid
```
After this PR - 
```
итого 16K
drwxr-x--- 2 nginx nginx 4,0K дек 22 18:08 .
drwxr-x--- 8 nginx nginx 4,0K дек 22 18:08 ..
-rw-r--r-- 1 nginx nginx 1,4K дек 22 18:08 access.log
-rw-r--r-- 1 nginx nginx  132 дек 22 18:08 error.log
```
Need remove log files or change owner to `nginx`
