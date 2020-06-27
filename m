From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql-workbench complains about missing org.freedesktop.secrets service
Date: Sat, 27 Jun 2020 01:51:13 +0000
Message-ID: <59833.c650472084@nixpkgs.nixlore.dev>
In-Reply-To: <59833@nixpkgs.nixlore.dev>
References: <59833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59833#issuecomment-650472084
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to run some secret service implementation like `services.gnome3.gnome-keyring.enable` or KeePassXC. KDE should have [ksecrets](https://github.com/KDE/ksecrets) but that does not appear to be packaged.

There is not really a way to solve this in Nix since we do not know which implementation does user want to use and D-Bus and systemd services need to be enabled globally 😿
