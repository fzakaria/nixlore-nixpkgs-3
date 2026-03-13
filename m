From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting containers is broken
Date: Fri, 13 Mar 2026 00:40:11 +0000
Message-ID: <43652.c4051362743@nixpkgs.nixlore.dev>
In-Reply-To: <43652@nixpkgs.nixlore.dev>
References: <43652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43652#issuecomment-4051362743
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A safer alternative to open a shell into a NixOS nspawn container seems to be using `machinectl shell root@<containername>`. That shell exits as soon as the container is stopped, and does not prevent future restarts.

I managed to recover my system by finding the abandoned systemd scope that was running the `nsenter` process for the `root-login` shell into the container, and stopping that scope (similar to what @jammus mentioned).
```
[root@host:/root]# pgrep -f "nsenter" | xargs -r ps -o unit= | sort -u
session-1178.scope

[root@host:/root]# systemctl list-units --type scope
  UNIT               LOAD   ACTIVE SUB       DESCRIPTION
  init.scope         loaded active running   System and Service Manager
  session-1178.scope loaded active abandoned Session 1178 of User <user>
[...]

[root@host:/root]# systemctl status session-1178.scope
● session-1178.scope - Session 1178 of User <user>
     Loaded: loaded (/run/systemd/transient/session-1178.scope; transient)
  Transient: yes
     Active: active (abandoned) since Mon 2026-03-02 20:08:08 EST; 1 week 2 days ago
 Invocation: <id>
         IP: 8.2M in, 8.2M out
         IO: 36.8M read, 0B written
      Tasks: 4
     Memory: 8.6M (peak: 11.7G)
        CPU: 2min 3.857s
     CGroup: /user.slice/user-1000.slice/session-1178.scope
             ├─1915443 /nix/store/<...>-sudo-1.9.17p2/bin/sudo nixos-container root-login <container>
             ├─1915445 /nix/store/<...>-sudo-1.9.17p2/bin/sudo nixos-container root-login <container>
             └─1915446 /nix/store/<...>-util-linux-2.41.3-bin/bin/nsenter --all -t 1913447 -- /nix/store/<...>-shadow-4.18.0-su/bin/su root -l

[root@host:/root]# systemctl stop session-1178.scope
```
(For an active session, I'd simply `kill -9` the nsenter process instead of stopping the full slice.)

Given that usage of `nsenter` for NixOS containers seems so error-prone and brittle, and that `nixos-container` uses `machinectl` underneath anyways to find the container's leader PID, I'm wondering whether it would just make sense to switch this to use `machinectl shell` instead?
```
[root@host:/root]# machinectl shell root@<container> /usr/bin/env echo "This runs in the container!"
Connected to machine <container>. Press ^] three times within 1s to exit session.
This runs in the container!
Connection to machine <container> terminated.
```
