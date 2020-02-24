From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Mon, 24 Feb 2020 20:38:58 +0000
Message-ID: <80871.c590537396@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590537396
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I can tell. Half sec for display-manager.service and then 8 sec to user-175.slice to load. 
Then nscd.service took 21 sec. After that. 38.5 sec user-1000.slice. And dev-fuse.device took 19.5 sec.

dhcpcd took 9.8 seconds, then nscd started within 7ms.
Then there's a long delay until the user with uid 1000 logs in and another long wait until fuse becomes active, which I believe is probably the actual issue.
Can you try to mount your dav mountpoint through startup scripts of your user instead of systemd?
At the far end you can see network-interfaces.target is very late and marks the point when all network interfaces are online. Which probably means that your dependencies on the network may slow down the whole boot of the system.
My suggestion would be to try and disable your network mounts (webdav, etc) during boot and see if that changes anything.
