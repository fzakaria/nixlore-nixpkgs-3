From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: on some setups, dbus-launch needs to be exported
Date: Sun, 01 Sep 2013 20:59:25 +0000
Message-ID: <894.c23632988@nixpkgs.nixlore.dev>
In-Reply-To: <894@nixpkgs.nixlore.dev>
References: <894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/894#issuecomment-23632988
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is not a bug. When logging via `su` dbus environment variables are inherited and that causes applications to crash. The correct way to login as root is `su -`, and problem does not occure there. Another option - use `sudo -i`.

Under regular user these crashes are not reproducable. Issue can be closed.
