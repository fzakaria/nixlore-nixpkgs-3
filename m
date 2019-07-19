From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: at-spi2-core has a large closure size
Date: Fri, 19 Jul 2019 15:38:32 +0000
Message-ID: <62421.c513276317@nixpkgs.nixlore.dev>
In-Reply-To: <62421@nixpkgs.nixlore.dev>
References: <62421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62421#issuecomment-513276317
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. So the solution untying D-Bus (real name of project `libdbus`) dependency on `systemd` on nonLinux seems to be a best solution. Seems like macOS supports `libdbus`.

It does but I have not yet come across an app that needs it. Most macOS users won't have dbus running, so compiling with libdbus support could lead to issues. Ideally we could make all of these dependencies optional. In some cases it doesn't make sense because libappindicator-gtk3, but those should be optional dependencies anyway.
