From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: use getrandom(2)
Date: Sat, 07 Dec 2019 21:46:59 +0000
Message-ID: <75140.c562889504@nixpkgs.nixlore.dev>
In-Reply-To: <75140@nixpkgs.nixlore.dev>
References: <75140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75140#issuecomment-562889504
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's other kernel versions in nixpkgs, but hopefully all > 3.17.

On the other hand, `hostapd` just falls back to `/dev/random` if `getrandom()` isn't supported on the running kernel:

```
wpa_printf(MSG_DEBUG,
+				   "random: getrandom() not supported, falling back to /dev/random");
```

so this should be a nobrainer.

Thanks a lot!
