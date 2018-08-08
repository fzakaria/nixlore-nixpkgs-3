From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Wed, 08 Aug 2018 20:50:58 +0000
Message-ID: <44307.c411547852@nixpkgs.nixlore.dev>
In-Reply-To: <44307@nixpkgs.nixlore.dev>
References: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307#issuecomment-411547852
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've looked into teamviewer source package.

in file `./opt/teamviewer/tv_bin/script/tvw_config` I found following unconditional declaration:
```
TV_PIDFILE='/var/run/teamviewerd.pid'
```
Then, in file `./opt/teamviewer/tv_bin/script/tvw_exec` 
```
function IsDaemonRunning()
{
  (
    #; Check if daemon is running - ignore for non-installed (TAR / TAR_QS)
    isInstalledTV || return 1

    exec &> /dev/null
    ps --no-heading -p $(cat "$TV_PIDFILE") | grep teamviewerd
  )
}
```
So I think internal teamviewer startup scripts don't support changing PIDFile.

My next guess is to use [GuessMainPID=true](https://www.freedesktop.org/software/systemd/man/systemd.service.html#GuessMainPID=) instead of PIDFile.
