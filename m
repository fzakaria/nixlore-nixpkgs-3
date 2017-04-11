From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.scheduling.fcron broken in 17.03
Date: Tue, 11 Apr 2017 14:06:22 +0000
Message-ID: <24814.c293274135@nixpkgs.nixlore.dev>
In-Reply-To: <24814@nixpkgs.nixlore.dev>
References: <24814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24814#issuecomment-293274135
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but now that I'm seeing it run.  I'm thinking just dropping the change in ownership is the best path.  It appears that the fcron daemon runs as root and expects those files to be owned by root.  I just created a new file and the permissions were set like so:

```
-rw------- 1 root  root  714 Apr 11 09:00 systab
-rw------- 1 root  fcron 459 Apr 11 09:00 systab.orig
```

This indicates that setting the owner of `/var/spool/fcron` with your proposed install command will be fine but the loop doesn't seem strictly necessary.  It would ensure that the permissions remain what is expected but fcron will also ensure that is the case.

Why do you do the group change with a loop instead of `chgrp fcron "/var/spool/fcron/*.orig"`?
