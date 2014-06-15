From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SLiMlock needs suid
Date: Sun, 15 Jun 2014 20:27:51 +0000
Message-ID: <2954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2954
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `services.xserver.displayManager.slim.theme` to use a custom theme. It works when I have to initially log in but if I lock my station by calling `slimlock` afterwards, the background images don't appear and the panel is misplaced. There are some error messages if I run it as a regular user:

```
[shana@lenalee:~]$ slimlock
error opening console: Permission denied
error locking console: Bad file descriptor
error unlocking console: Bad file descriptor

[shana@lenalee:~]$ su
Password: 

[root@lenalee:/home/shana]# slimlock

[root@lenalee:/home/shana]# exit
```

but calling it as root after the session has started does not ‘fix’ the problem.

PS: It would appear that the module is poorly documented. The path has to point to a `.tar.gz` containing `default` directory which then contains your own theme files otherwise your X session won't start again. I am mentioning this in case you want to replicate this. A seemingly useless symlink pointing to itself also seems to be created in the resulting slim-theme derivation…

FTR:

```
[shana@lenalee:~]$ echo $SLIM_THEMESDIR 
/nix/store/9x4hlgswgdgfy08g8x7758s9ygcnvg2x-slim-theme

[shana@lenalee:~]$ l /nix/store/9x4hlgswgdgfy08g8x7758s9ygcnvg2x-slim-theme/
total 2.7M
dr-xr-xr-x    3 root nixbld 4.0K Jan  1  1970 .
drwxrwxr-t 2222 root nixbld 2.7M Jun 15 16:00 ..
dr-xr-xr-x    2 root nixbld 4.0K Jan  1  1970 default

[shana@lenalee:~]$ l /nix/store/9x4hlgswgdgfy08g8x7758s9ygcnvg2x-slim-theme/default/
total 1.9M
dr-xr-xr-x 2 root nixbld 4.0K Jan  1  1970 .
dr-xr-xr-x 3 root nixbld 4.0K Jan  1  1970 ..
-r-xr-xr-x 1 root nixbld 1.8M Jan  1  1970 background.jpg
lrwxrwxrwx 1 root nixbld    7 Jan  1  1970 default -> default
-r-xr-xr-x 1 root nixbld  274 Jan  1  1970 panel.png
-r-xr-xr-x 1 root nixbld 1.3K Jan  1  1970 slim.theme
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2954
