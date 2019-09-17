From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab module unsafe path transition after upgrade to 19.09
Date: Tue, 17 Sep 2019 19:13:03 +0000
Message-ID: <68972.c532361235@nixpkgs.nixlore.dev>
In-Reply-To: <68972@nixpkgs.nixlore.dev>
References: <68972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68972#issuecomment-532361235
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`/var/www`:
```
  File: /var/www
  Size: 4096            Blocks: 8          IO Block: 4096   directory
Device: 801h/2049d      Inode: 392249      Links: 20
Access: (0755/drwxr-xr-x)  Uid: (   60/   nginx)   Gid: (   60/   nginx)
Access: 2019-09-17 17:16:10.588395454 +0200
Modify: 2019-08-28 20:50:27.315341566 +0200
Change: 2019-08-28 20:50:27.315341566 +0200
 Birth: -
```

`/var/www/gitlab`:
```
  File: /var/www/gitlab
  Size: 4096            Blocks: 8          IO Block: 4096   directory
Device: 801h/2049d      Inode: 512496      Links: 14
Access: (0750/drwxr-x---)  Uid: (  165/  gitlab)   Gid: (  165/  gitlab)
Access: 2019-09-17 17:21:50.345328362 +0200
Modify: 2019-09-13 19:36:05.289504303 +0200
Change: 2019-09-13 19:36:05.289504303 +0200
 Birth: -
```

Edit: Here's `stat -c "%a %n" /var/www/gitlab/*`:
```
771 /var/www/gitlab/backup
771 /var/www/gitlab/builds
771 /var/www/gitlab/config
771 /var/www/gitlab/custom_hooks
771 /var/www/gitlab/db
660 /var/www/gitlab/db-created
660 /var/www/gitlab/db-seeded
644 /var/www/gitlab/gitlab_shell_secret
711 /var/www/gitlab/home
777 /var/www/gitlab/lib
771 /var/www/gitlab/log
2770 /var/www/gitlab/repositories
771 /var/www/gitlab/shared
771 /var/www/gitlab/shell
771 /var/www/gitlab/tmp
771 /var/www/gitlab/uploads
660 /var/www/gitlab/VERSION
```
