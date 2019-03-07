From: "dniku" <dniku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptimed: No database
Date: Thu, 07 Mar 2019 12:01:02 +0000
Message-ID: <22437.c470499721@nixpkgs.nixlore.dev>
In-Reply-To: <22437@nixpkgs.nixlore.dev>
References: <22437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22437#issuecomment-470499721
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably do.

I have some extra details on the issue:

```
ser@rpi ~> sudo ls -l /var/spool/
total 4
drwx------ 2 uptimed nogroup 4096 Mar  3 22:11 uptimed
ser@rpi ~> sudo ls -l /var/spool/uptimed
total 0
ser@rpi ~> sudo -u uptimed ls -l /var/spool/uptimed
ls: cannot access '/var/spool/uptimed': Permission denied
ser@rpi ~> sudo -u uptimed whoami
uptimed
ser@rpi ~> sudo -u uptimed touch /var/spool/uptimed/test
touch: cannot touch '/var/spool/uptimed/test': Permission denied
```

So it seems that the `uptimed` user cannot write to the directory even though it owns it.
