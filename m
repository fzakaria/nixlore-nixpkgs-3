From: "enricozb" <enricozb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Sat, 15 Jan 2022 03:00:56 +0000
Message-ID: <68489.c1013595051@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1013595051
X-GitHub-Login: enricozb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening, however, for me I get the following logs:
```
$ journalctl -b -u localtime
-- Journal begins at Sat 2021-10-30 15:15:44 EDT, ends at Fri 2022-01-14 21:58:35 EST. --
Jan 14 17:17:13 frame systemd[1]: Started Timezone Updater Daemon.
```
I need to run `sudo -u localtimed localtimed` for the timezone to be set. Without using the `localtimed` user it fails with
```
localtimed: Failed to set timezone: <my timezone>
```
However after running `sudo -u localtimed localtimed`, `localtimed` as my personal user works without issue and reports:
```
2022/01/14 21:59:48 Updated timezone to: <my timezone>
```
