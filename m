From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easytag needs dconf as dependency
Date: Sat, 08 Sep 2018 05:40:34 +0000
Message-ID: <33043.c419615137@nixpkgs.nixlore.dev>
In-Reply-To: <33043@nixpkgs.nixlore.dev>
References: <33043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33043#issuecomment-419615137
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome3.dconf` is a system service that needs to be added to `services.dbus.packages` by your desktop environment. If you create your own environment, you will need to add it yourself (adding `programs.dconf.enable = true;` to `configuration.nix` should work). Nix does not contain a mechanism for representing a dependency on a service.
