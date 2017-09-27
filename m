From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup: Backup job might break due to garbage collection
Date: Wed, 27 Sep 2017 05:57:44 +0000
Message-ID: <29031.c332417092@nixpkgs.nixlore.dev>
In-Reply-To: <29031@nixpkgs.nixlore.dev>
References: <29031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29031#issuecomment-332417092
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb I have merged your systemd-timer config into #29703.

This still leaves the crontab issue, which is of general interest for the release.

If you add
```
services.cron.systemCronJobs = [ "* * * * * root true" ];
```
to your config, is `/etc/crontab` updated correctly, and what is the result of running `crontab -l` as root?
