From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Sun, 08 Jan 2017 22:29:38 +0000
Message-ID: <16027.c271184798@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#issuecomment-271184798
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst: Thanks. I added the "city" database to the list.

A couple of issues that are still nagging me:

* In addition to running when the timer triggers, it also runs on every boot. This was intended to deal with the initial setup, but as is it runs more often than desired. I looked at systemd timer config and found nothing appropriate. I did manage to get something different (not necessarily better) by adding a 2nd service with ConditionPathExists on the databaseDir, so that we have a initial setup run unless that dir exists. But then the service isn't run when the database list changes...

* If entries are changed/removed from the database list, stale database files will be left in /var/lib/geoip-databases.

I'll have a look in the next days and see if I come up with something to address this.
