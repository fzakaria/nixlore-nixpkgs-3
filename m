From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starting my NixOS container fails since systemd 217 update
Date: Mon, 24 Nov 2014 19:16:39 +0000
Message-ID: <5116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5116
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting my container with the name "irc" consistently fails with this error message:

```
Nov 24 20:12:04 sauerstoff systemd[1]: Starting Container 'irc'...
Nov 24 20:12:05 sauerstoff container irc[27077]: Spawning container irc on /crypted/containers/irc.
Nov 24 20:12:05 sauerstoff container irc[27077]: Press ^] three times within 1s to kill container.
Nov 24 20:12:05 sauerstoff container irc[27077]: Container irc failed with error code 1.
Nov 24 20:12:05 sauerstoff systemd[1]: container@irc.service: main process exited, code=exited, status=1/FAILURE
Nov 24 20:12:05 sauerstoff container irc[27086]: Could not kill machine: No machine 'irc' known
```

I used git-bisect to track it down to commit 884ff252fd735a5a22bef43cb22b9ddeeed56a5c, which is the update to systemd 217.

This _may_ be related to #4989 - I'm investigating that now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5116
