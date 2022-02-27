From: "jqqqqqqqqqq" <jqqqqqqqqqq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ wifi does not work until the service is restarted
Date: Sun, 27 Feb 2022 21:38:41 +0000
Message-ID: <82462.c1053690876@nixpkgs.nixlore.dev>
In-Reply-To: <82462@nixpkgs.nixlore.dev>
References: <82462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82462#issuecomment-1053690876
X-GitHub-Login: jqqqqqqqqqq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ertw Your typo is carried to the internet [example](https://gist.github.com/CRTified/c1fd0ec813e6674904f1b2587b4ac5ec#file-configuration-nix-L22)
```
options cf680211 ieee80211_regdom="US"
```

it should be `cfg80211` instead of `cf680211`.

Took me a tremedous long time to figure out.

Without fixing this typo, the output below is `00` and I cannot associate with any network
```
root@nixos ~# cat /sys/module/cfg80211/parameters/ieee80211_regdom
US
```
