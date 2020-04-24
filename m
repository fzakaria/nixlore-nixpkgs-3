From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd ignoring special prefixes
Date: Fri, 24 Apr 2020 22:58:37 +0000
Message-ID: <81727.c619272451@nixpkgs.nixlore.dev>
In-Reply-To: <81727@nixpkgs.nixlore.dev>
References: <81727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81727#issuecomment-619272451
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there no way to utilize command prefixes in systemd on NixOS at the moment, then?
e.g. `ExecStartPre=-"some commands to execute here"`

According to the documentation (via the [ExecStartPre](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStartPre=) section on the `systemd.service` page):
> If any of those commands (not prefixed with "-") fail, the rest are not executed and the unit is considered failed.
