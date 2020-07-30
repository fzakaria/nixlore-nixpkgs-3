From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wi-Fi fails to work when connman is enabled with networking.connman.enable = true.
Date: Thu, 30 Jul 2020 10:59:21 +0000
Message-ID: <23196.c666297936@nixpkgs.nixlore.dev>
In-Reply-To: <23196@nixpkgs.nixlore.dev>
References: <23196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23196#issuecomment-666297936
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#56125 fixes the issue with `iwd` but the problem is still present with `wpa_supplicant`.

I can open a new GitHub issue allright, but the problem on the latest stable **20.03** (fresh installation) is the same as described here with the same workaround https://github.com/NixOS/nixpkgs/issues/23196#issuecomment-392932006).

If the problem has been fixed in unstable, unfortunately it does not make the situation any better for users that are on the stable channel.

Also, AFAIU this does not even seem to be fixed in unstable, because `networking.wireless.enable` with no networks configured still relies on a `/etc/wpa_supplicant.conf` file 

https://github.com/NixOS/nixpkgs/blob/0e623f14b645ce0e773efb700f10c28eb2b7d5fd/nixos/modules/services/networking/wpa_supplicant.nix#L7

https://github.com/NixOS/nixpkgs/blob/0e623f14b645ce0e773efb700f10c28eb2b7d5fd/nixos/modules/services/networking/wpa_supplicant.nix#L28 

that may or may not exist. In the case of connman, that file does not exist, which causes the wpa supplicant service to fail which causes connman to be unable to use wifi.
