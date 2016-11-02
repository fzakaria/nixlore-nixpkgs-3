From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Wed, 02 Nov 2016 21:26:13 +0000
Message-ID: <18825.c258004044@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-258004044
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a problem with multiline commands

```
$ sudo nixos-container run phab -- cd /var && ls -la
```

will list all in $PWD, and if I put it with quotes I get

```
$ sudo nixos-container run phab -- 'cd /var && ls -la'
Connected to machine phab. Press ^] three times within 1s to exit session.
/bin/sh: cd /var && ls -la: No such file or directory
Connection to machine phab terminated.
```

This isn't a bug with machinectl, because:

```
$ sudo machinectl shell phab "$(readlink -f $(which bash))" -l -c 'cd /var && ls -la'
Connected to machine phab. Press ^] three times within 1s to exit session.
total 36
drwxr-xr-x  9 root        root        4096 Nov  2 19:04 .
drwxr-xr-x 14 root        root        4096 Nov  2 17:00 ..
drwxr-xr-x  4 root        root        4096 Nov  2 17:00 db
dr-xr-xr-x  2 root        root        4096 Nov  2 17:00 empty
drwxr-xr-x  6 root        root        4096 Nov  2 17:00 lib
lrwxrwxrwx  1 root        root           9 Nov  2 17:00 lock -> /run/lock
drwxr-xr-x  3 root        root        4096 Nov  2 17:00 log
drwxr-xr-x 10 phabricator phabricator 4096 Nov  2 18:34 phabricator
lrwxrwxrwx  1 root        root           4 Nov  2 17:00 run -> /run
lrwxrwxrwx  1 root        root          51 Nov  2 19:04 setuid-wrappers -> /run/setuid-wrapper-dirs/setuid-wrappers.wJTl7QXTG0
drwxr-xr-x  3 root        root        4096 Nov  2 17:01 spool
drwxrwxrwt  2 root        root        4096 Nov  2 17:00 tmp
Connection to machine phab terminated.
```
