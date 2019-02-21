From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using connman with iwd is impossible due to incorrect assertion
Date: Thu, 21 Feb 2019 20:26:41 +0000
Message-ID: <56125.c466153384@nixpkgs.nixlore.dev>
In-Reply-To: <56125@nixpkgs.nixlore.dev>
References: <56125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56125#issuecomment-466153384
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `master`, the only supported way to use `iwd` is to use it as a standalone wireless daemon. Even if you assertion was disabled, it wouldn't make a difference, since the configurations don't allow for `iwd` to connect to `connman`. The default `iwd.service` is setup for `dbus` which differs from the one that is required [1]. Though it does look like it's relatively easy to enable `iwd` integration with the addition of two services, for now it might be better to just override the module manually on your local configuration.

[1] https://wiki.archlinux.org/index.php/ConnMan#Using_iwd_instead_of_wpa_supplicant
