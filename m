From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.scheduling.fcron broken in 17.03
Date: Thu, 04 May 2017 01:16:11 +0000
Message-ID: <24814.c299077344@nixpkgs.nixlore.dev>
In-Reply-To: <24814@nixpkgs.nixlore.dev>
References: <24814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24814#issuecomment-299077344
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the install command is now causing problems on newly activated fcrons:

```
May 03 20:02:34 mycroft systemd[1]: Starting fcron daemon...
May 03 20:02:34 mycroft fcrontab[2900]: Could not chdir to /var/spool/fcron: Permission denied
May 03 20:02:34 mycroft fcron-pre-start[2883]: 2017-05-03 20:02:34 ERROR Could not chdir to /var/spool/fcron: Permission denied
May 03 20:02:34 mycroft systemd[1]: fcron.service: Control process exited, code=exited status=1
May 03 20:02:34 mycroft systemd[1]: Failed to start fcron daemon.
May 03 20:02:34 mycroft systemd[1]: fcron.service: Unit entered failed state.
May 03 20:02:34 mycroft systemd[1]: fcron.service: Failed with result 'exit-code'.
```

The permissions on `/var/spool/fcron`:

```
[root@mycroft:~]# ls -la /var/spool/fcron
total 8
drwxrwx--- 2 fcron fcron 4096 May  3 20:00 .
drwx------ 4 root  root  4096 May  3 20:00 ..
```

Looks like the install command needs to set the s bits for user and group.  Permissions on a working fcron:

```
giskard ~ # ls -la /var/spool/fcron
total 24
drwsrws---  2 fcron fcron 4096 May  3 20:11 .
drwxr-xr-x 12 root  root  4096 Oct  6  2012 ..
-rw-r--r--  1 root  root     0 Jan 14 20:05 .keep_sys-process_fcron-0
-rw-------  1 root  root  1852 May  3 20:11 alunduil
-rw-r-----  1 fcron fcron 1394 Jan  3  2015 alunduil.orig
-rw-------  1 root  root   821 May  3 20:11 systab
-rw-------  1 root  fcron 1842 Jan 14 20:07 systab.orig
```

Looks like the install should be using 6770 for mode to truly fix this.
