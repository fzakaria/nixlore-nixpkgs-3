From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use systemd automounts to support a client using NFS over wifi
Date: Fri, 07 Jul 2017 16:12:54 +0000
Message-ID: <27219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27219
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When mounting an NFS file system over a wireless connection configured via Network Manager in combination with Plasma5 results in a hanging system when the connection is gone or not present yet (as can be the case with wifi). This KDE behaviour has existed for over a decade (https://bugs.launchpad.net/ubuntu/+source/nfs-utils/+bug/164120).

>The autofs module looks pretty unmaintained - it hasn't seen a commit since 2012. We should probably just remove it, unless there is some compelling use case that systemd's automount units don't provide.
https://github.com/NixOS/nixpkgs/issues/27202

I would like to see an example, but preferably a section documented in the manual how to achieve this functionality using just systemd. 

Once that has happened, I'd be OK with deprecating  `autofs` and subsequently removing it. 

Version: master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27219
