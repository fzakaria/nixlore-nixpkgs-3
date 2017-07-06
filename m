From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nfs-utils.service executes /bin/true???
Date: Thu, 06 Jul 2017 18:18:53 +0000
Message-ID: <27185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27185
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`/bin/true` doesn't even exist on NixOS, so why would it reference it? @abbradar 

```
cat /nix/store/b3ld96a0fb6w2dqajhm34g8j4j6ffnnk-nfs-utils-2.1.1/etc/systemd/system/nfs-utils.service
[Unit]
Description=NFS server and client services
# This service should never be stopped, only restarted.
# When it is re-started, all other services which declare
# themselves to be "PartOf" this service will also be
# restarted. Thus
#   systemctl restart nfs-utils
# will restart all daemons which are part of nfs-utils
# and which are running.  This is useful after a software
# update.

# This is a "service" rather than "target" so that we
# don't need to say "systemctl restart nfs-utils.target".
[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/bin/true
```

### Steps to reproduce

## Technical details

* System: (NixOS: 17.03.git.81fceb2 (Gorilla))

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27185
