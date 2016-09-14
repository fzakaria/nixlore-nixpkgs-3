From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre segfault on start on master
Date: Wed, 14 Sep 2016 13:04:10 +0000
Message-ID: <18535.c247005919@nixpkgs.nixlore.dev>
In-Reply-To: <18535@nixpkgs.nixlore.dev>
References: <18535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18535#issuecomment-247005919
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh yes, it's a GUI program.
Adding the current `DBUS_SESSION_BUS_ADDRESS` and the current `DISPLAY` values to `shell.nix` (with the `export` under `shellHook`) does not change the things: the `pure` command works, the unpure segfaults.

At the same time, unsetting `DBUS...` before calling calibre leads to a segfault. Unsetting DISPLAY prevents it from starting because `QXcbConnection: Could not connect to display`.

I'm trying `printenv` to see what changes
