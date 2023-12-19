From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request - Wireless Regulatory Domain
Date: Tue, 19 Dec 2023 08:08:10 +0000
Message-ID: <25378.c1862295490@nixpkgs.nixlore.dev>
In-Reply-To: <25378@nixpkgs.nixlore.dev>
References: <25378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25378#issuecomment-1862295490
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I tried your suggestion but it doesn't seem to apply correctly. Using `iw` (`nix-shell -p iw`), it still reads as the wrong regulatory domain afterwards. I _can_ set the domain to something else using `iw` but that doesn't persist between boots.

Using `systool`, I can see that the parameter is set correctly:

```
  Parameters:
    bss_entries_limit   = "1000"
    cfg80211_disable_40mhz_24ghz= "N"
    ieee80211_regdom    = "US"
```

Is `iw` mis-reading it?
