From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: fix hidden dependency on ul(1) on Linux
Date: Sun, 28 Feb 2016 13:24:56 +0000
Message-ID: <13368.c189871948@nixpkgs.nixlore.dev>
In-Reply-To: <13368@nixpkgs.nixlore.dev>
References: <13368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13368#issuecomment-189871948
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cd /nix/store/5shwcd178vdmsbl1xgrvwj57m2myja6g-fish-2.2.0/share && grep -r /bin/ . | grep -v /nix/store
./fish/completions/netcat.fish:complete -r -c nc -s c -d "Same as -e, but use /bin/sh"
./fish/completions/duply.fish:complete --command duply --no-files --condition '__fish_is_first_token' --arguments '(/bin/ls /etc/duply ^/dev/null) (/bin/ls ~/.duply ^/dev/null)' --description 'Profile'
./fish/completions/xrdb.fish:complete -c xrdb -o cpp -r           -d 'preprocessor to use [/usr/bin/mcpp]'
./fish/functions/__fish_complete_users.fish:    if test -x /usr/bin/getent
./fish/functions/__fish_print_users.fish:   if test -x /usr/bin/getent
./fish/functions/__fish_print_users.fish:   else if test -x /usr/bin/dscl # OS X support
./fish/functions/__fish_complete_groups.fish:   if test -x /usr/bin/getent
./fish/functions/help.fish: # OS X /usr/bin/open swallows fragments (anchors), so use osascript
./fish/functions/__fish_config_interactive.fish:                /usr/bin/command-not-found $argv[1]
./fish/functions/__fish_config_interactive.fish:        else if test -f /run/current-system/sw/bin/command-not-found
./fish/functions/__fish_config_interactive.fish:                /run/current-system/sw/bin/command-not-found $argv
./fish/functions/__fish_print_hostnames.fish:   if test -x /usr/bin/getent
```
