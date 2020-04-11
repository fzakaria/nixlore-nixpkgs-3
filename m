From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I undefine a systemd option
Date: Sat, 11 Apr 2020 13:07:01 +0000
Message-ID: <84955.c612417331@nixpkgs.nixlore.dev>
In-Reply-To: <84955@nixpkgs.nixlore.dev>
References: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955#issuecomment-612417331
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I don't quite understand how that works: How would we use that to allow a user to get rid of e.g.

```
systemd.nginx.serviceConfig.StartLimitInterval = "1min";
```

defined in nginx, so that systemd's default `StartLimitInterval` is used instead of what's defined in the NixOS nginx module?

Setting that to the empty string gets you a read `Failed to parse sec value, ignoring:` message in `journalctl`.

> We can't really "make fields disappear" if we ship a upstream unit and just add overrides on top.

That's right, but I'm mainly concerned about overriding things defined in NixOS `systemd.services.*` module units, not upstream-shipped ones.

In derivations, setting e.g. `configureFlags` to `null` makes that entire environment variable disappear from the builder environment; it seems to me the same approach could be used here.
