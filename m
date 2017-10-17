From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Tue, 17 Oct 2017 21:59:59 +0000
Message-ID: <29873.c337386143@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-337386143
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this bug report: https://bugzilla.opensuse.org/show_bug.cgi?id=1035555

> I discovered that the file /etc/dbus-1/system.d/nm-strongswan-service.conf was present on Leap 42.2, but absent on Tumbleweed.  Copying this file from my 42.2 system resolved the issue.

Maybe you could try to create that file (like `environment.etc."/dbus-1/system.d/nm-strongswan-service.conf" = { }`), I would have no idea what to put there though.  Maybe you can find an example of what it's supposed to look like from another distro?
