From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM: No such interface 'org.freedesktop.DisplayManager.AccountsService'
Date: Wed, 15 Aug 2018 11:30:31 +0000
Message-ID: <45059.c413170960@nixpkgs.nixlore.dev>
In-Reply-To: <45059@nixpkgs.nixlore.dev>
References: <45059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45059#issuecomment-413170960
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the dbus module does not use `/run/current-system/sw/share/dbus-1/interfaces`, it creates a configuration file:

https://github.com/NixOS/nixpkgs/blob/cc288eef072c5feb6dd74740799a1349ef8fa58e/nixos/modules/services/system/dbus.nix#L13

The directory is probably just a side effect of something adding `/share` to `environment.pathsToLink`.
