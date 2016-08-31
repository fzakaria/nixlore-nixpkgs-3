From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuid-wrapper activation: Approximate atomicity
Date: Wed, 31 Aug 2016 09:44:35 +0000
Message-ID: <18126.c243713600@nixpkgs.nixlore.dev>
In-Reply-To: <18126@nixpkgs.nixlore.dev>
References: <18126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18126#issuecomment-243713600
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I'm using what ever nixops is using.

Next error: `dummy> moving /var/setuid-wrappers-new to /var/setuid-wrappers-tmp: Directory not empty`

```
[root@dummy:~]# ls /var/setuid-wrappers-tmp
chfn                            newgrp          ping6.real                  su
chfn.real                       newgrp.real     ping.real                   sudo
dbus-daemon-launch-helper       newuidmap       pkexec                      sudoedit
dbus-daemon-launch-helper.real  newuidmap.real  pkexec.real                 sudoedit.real
fusermount                      passwd          polkit-agent-helper-1       sudo.real
fusermount.real                 passwd.real     polkit-agent-helper-1.real  su.real
newgidmap                       ping            sg                          unix_chkpwd
newgidmap.real                  ping6           sg.real                     unix_chkpwd.real
```
