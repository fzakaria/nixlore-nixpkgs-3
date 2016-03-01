From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crontab not able to read a user crontab from a file
Date: Tue, 01 Mar 2016 20:53:58 +0000
Message-ID: <7730.c190898974@nixpkgs.nixlore.dev>
In-Reply-To: <7730@nixpkgs.nixlore.dev>
References: <7730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7730#issuecomment-190898974
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I can reproduce now but the second way also fails for me, in a different way:
```
$ echo * 0 0 * * echo hi > mycrontab
$ crontab mycrontab
cannot chdir(/var/cron), bailing out.
/var/cron: Permission denied
$ crontab - < mycrontab
"-":1: bad day-of-month
errors in crontab file, can't install.
```
