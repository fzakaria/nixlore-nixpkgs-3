From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Tue, 18 Sep 2018 22:21:56 +0000
Message-ID: <32045.c422577503@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-422577503
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my environment /run/lirc is changed by lircd.service during start. And since RuntimeDirectoryPreserve not delete any more. I used irw for testing lircd.
I do not understand why our systems behave differently.

My first proposal of that PR used ExecStartPre to create and chown the folder. A reviewer proposed the option RuntimeDirectory.
The path /run/lirc/lircd is default, so I think we should not change it.

Am 18. September 2018 22:22:52 MESZ schrieb Ben Wolsieffer <notifications@github.com>:
>`RuntimeDirectoryPreserve` does not fix the problem, because
>`/run/lirc` is owned by root when it is created by the `lircd.socket`
>unit, and the ownership does not get changed to `lirc:lirc` when
>`lircd.service` starts, so lircd is unable to write the PID file there.
>If I put the PID file somewhere else, it works correctly (but then
>there is no reason to use `RuntimeDirectory` in the first place). It
>seems like systemd is not designed to store the socket in the
>`RuntimeDirectory`.
>
>Also, the original problem with `RuntimeDirectory` was not that the
>directory is deleted when `lircd.service` stops, but that it appears to
>be deleted and recreated before the service starts. When a connection
>is received on the socket, the `lircd.service` is started, `/run/lirc`
>is recreated and systemd passes the file descriptor of the socket to
>`lircd`. This allows it to respond to one connection, but the next
>fails because the socket was deleted.
>
>Some alternatives I can think of are to store the socket somewhere
>else, prevent lircd from creating a PID file (I don't think there is an
>option for this), or manually set the permissions on the directory in
>an `ExecStartPre` script.
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-422539177

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
