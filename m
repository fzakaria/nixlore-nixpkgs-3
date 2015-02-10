From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsnapshot fails due to no permission to write /var/log/rsnapshot
Date: Tue, 10 Feb 2015 19:08:16 +0000
Message-ID: <6289.c73761879@nixpkgs.nixlore.dev>
In-Reply-To: <6289@nixpkgs.nixlore.dev>
References: <6289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6289#issuecomment-73761879
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modifying the configuration to write the logfile to `/home/<myuser>/.rsnapshot.log` fails then with:
```
echo 22090 > /run/rsnapshot.pid
----------
rsnapshot encountered an error! The program was invoked with these options:
/run/current-system/sw/bin/rsnapshot -v -c ./gen-rsnapshot.conf hourly
----------
ERROR: Could not write lockfile /run/rsnapshot.pid: Permission denied
```
(The file is `./gen-rsnapshot.pid` because I manually copied the config out of
the nix store to modify it, because rsnapshot fails to build because the hash
does not match in the lastest nixpkgs)
