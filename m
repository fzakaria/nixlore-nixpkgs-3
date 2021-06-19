From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wi-Fi fails to work when connman is enabled with networking.connman.enable = true.
Date: Sat, 19 Jun 2021 19:21:31 +0000
Message-ID: <23196.c864452616@nixpkgs.nixlore.dev>
In-Reply-To: <23196@nixpkgs.nixlore.dev>
References: <23196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23196#issuecomment-864452616
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU no, it does not, it just sets `networking.wireless` to `true` (and disables NetworkManager).

I guess that ideally, it should create a dummy `/etc/wpa_supplicant.conf` if none exists, and at the same time `networking.wireless` should disable the warning if connman is enabled.
