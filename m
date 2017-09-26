From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Tue, 26 Sep 2017 06:30:19 +0000
Message-ID: <29703.c332099638@nixpkgs.nixlore.dev>
In-Reply-To: <29703@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#issuecomment-332099638
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK @Mic92, have rebased on latest nixos-unstable channel and squashed.

I also removed usage of the `mysqldump -u` option, and changed the test to use the `mysqlbackup` user.

Two other tangentially related things:
1. In the next version, we could consider not using a bash script for database backups (shell script mistakes have been known to cause data loss for some people).
2. I think the `/etc/crontab` issues seen are related to #29031. @Mic92, would you have anything to add about that?
