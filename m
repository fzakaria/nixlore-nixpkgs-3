From: "adrianparvino" <adrianparvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Sat, 30 Nov 2019 12:29:02 +0000
Message-ID: <70352.c559960249@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-559960249
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this caused a regression on our machines.

58fb23f72ad
```
exchange.> reloading the following units: dbus.service, firewall.service
```

6317f5b81ce
```
exchange.> stopping the following units: dbus.service, dbus.socket, nscd.service
exchange.> Failed to create bus connection: Connection refused
```

Additional information: I'm using https://github.com/NixOS/nixpkgs/pull/46013 to remove polkit from our build which I believe is what resulted in the breaking combination.
