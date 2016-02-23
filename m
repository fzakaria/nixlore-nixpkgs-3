From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Using X without a Display Manager
Date: Tue, 23 Feb 2016 13:21:29 +0000
Message-ID: <13339.c187695859@nixpkgs.nixlore.dev>
In-Reply-To: <13339@nixpkgs.nixlore.dev>
References: <13339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13339#issuecomment-187695859
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am simply not sure what to documents here.

My understanding is (it can be copied into documentation as-is if there is a section for it):

`systemd` auditing and session management code currently assumes that there is a single process managing taking over the virtual terminals. In particular, this makes it impossible to use a logged in session at some terminal to launch an `Xorg` session (that will naturally be on another terminal) without going through `systemctl`.

If you really want to be able to spawn multiple `Xorg` sessions you can try taking a look at https://github.com/7c6f434c/7c6f434c-configurations/tree/master/initrd-to-read-boot and join the development — but currently this code runs with `busybox` as `init` and gives up any service supervision (although it does have start scripts for `CUPS` and `Xorg`).
