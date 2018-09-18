From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Tue, 18 Sep 2018 20:22:43 +0000
Message-ID: <32045.c422539177@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-422539177
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`RuntimeDirectoryPreserve` does not fix the problem, because `/run/lirc` is owned by root when it is created by the `lircd.socket` unit, and the ownership does not get changed to `lirc:lirc` when `lircd.service` starts, so lircd is unable to write the PID file there. If I put the PID file somewhere else, it works correctly (but then there is no reason to use `RuntimeDirectory` in the first place). It seems like systemd is not designed to store the socket in the `RuntimeDirectory`.

Also, the original problem with `RuntimeDirectory` was not that the directory is deleted when `lircd.service` stops, but that it appears to be deleted and recreated before the service starts. When a connection is received on the socket, the `lircd.service` is started, `/run/lirc` is recreated and systemd passes the file descriptor of the socket to `lircd`. This allows it to respond to one connection, but the next fails because the socket was deleted.

Some alternatives I can think of are to store the socket somewhere else, prevent lircd from creating a PID file (I don't think there is an option for this), or manually set the permissions on the directory in an `ExecStartPre` script.
