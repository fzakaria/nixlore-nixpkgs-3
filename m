From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wi-Fi fails to work when connman is enabled with networking.connman.enable = true.
Date: Mon, 14 Sep 2020 18:58:48 +0000
Message-ID: <23196.c692249023@nixpkgs.nixlore.dev>
In-Reply-To: <23196@nixpkgs.nixlore.dev>
References: <23196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23196#issuecomment-692249023
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm happy that this has been reopened although, looking at the code on master, I have the feeling that this is not yet solved.

The problem is that connman sets `networking.wifi.enable` to `true` but it does not set a default configuration for `wpa_supplicant` causing the `wpa_supplicant` service to fail.

I wish I had more time to look into it since it's been bothering me for a while. I hope that eventually I'll be able to post a PR.

Thanks for keeping this issue open.
