From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Sun, 24 Sep 2017 16:26:26 +0000
Message-ID: <29703.c331721157@nixpkgs.nixlore.dev>
In-Reply-To: <29703@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#issuecomment-331721157
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I have updated the test to check that the system crontab is not empty.

I'm wondering if `/etc/crontab` has been previously edited by the user, will NixOS overwrite it? My test is:
1. `echo lah > /etc/crontab`
2. edit `configuration.nix` and add `services.mysqlBackup.period = "*/5 * * * *";`
3. `nixos-rebuild switch`
4. `cat /etc/crontab`
Seems OK to me. What output do you get from `nixos-option services.cron.enable` ?
