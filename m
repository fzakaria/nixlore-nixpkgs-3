From: "hedefalk" <hedefalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Fri, 20 Mar 2020 11:58:57 +0000
Message-ID: <57477.c601663965@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-601663965
X-GitHub-Login: hedefalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been iterating over a desktop machine and been going from something that felt almost instant to something that is terribly slow, about a minute. It seems I'm spending about 45 secs in "setting up tmpfiles". 

I was using home-manager from the build at some point, but have removed it.

```
$ ( echo start; sudo nixos-rebuild switch 2>&1; echo done ) | while read LINE; do echo "$(date +%s.%N) $LINE"; done
1584705236.059661095 start
[sudo] password for viktor:
1584705239.299187817 building Nix...
1584705239.750986723 building the system configuration...
1584705242.609866480 updating GRUB 2 menu...
1584705242.666183576 activating the configuration...
1584705242.706777323 setting up /etc...
1584705242.887951465 reloading user units for sddm...
1584705242.941042931 reloading user units for viktor...
1584705243.162807841 setting up tmpfiles
1584705333.316801979 done
```

UPDATE: never mind.

I had accidentally left this while trying something out:

```
let
  home-manager = builtins.fetchTarball
    "https://github.com/rycee/home-manager/archive/master.tar.gz";
```

Went from a minute to a second for a noop change :)
