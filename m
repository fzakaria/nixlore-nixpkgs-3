From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runuser from utillinux doesn't work.
Date: Sun, 17 Apr 2016 15:12:39 +0000
Message-ID: <14701.c211042602@nixpkgs.nixlore.dev>
In-Reply-To: <14701@nixpkgs.nixlore.dev>
References: <14701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14701#issuecomment-211042602
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The util-linux (2.27.1-6ubuntu3) package in ubuntu xenial ships with the following pam.d config:

```
root@49f3316d64c6:/# cat /etc/pam.d/runuser
#%PAM-1.0
auth        sufficient  pam_rootok.so
session     optional    pam_keyinit.so revoke
session     required    pam_limits.so
session     required    pam_unix.so
root@49f3316d64c6:/# cat /etc/pam.d/runuser-l 
#%PAM-1.0
auth        include     runuser
session     optional    pam_keyinit.so force revoke
-session    optional    pam_systemd.so
session     include     runuser
```
